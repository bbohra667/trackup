import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/app.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/router.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/core/url/url_extractor.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';
import 'package:trackup/features/home/track_url_bottom_sheet.dart';
import 'package:trackup/services/share/share_intent_service.dart';

class _FakeShareIntentService extends ShareIntentService {
  _FakeShareIntentService({this.initialUrl});

  final String? initialUrl;
  void Function(String url)? listener;

  @override
  Future<String?> fetchInitialSharedUrl() async =>
      UrlExtractor.extractFirstUrl(initialUrl);

  @override
  void listen(void Function(String url) onUrlReceived) {
    listener = onUrlReceived;
  }

  void emitSharedText(String rawText) {
    final extracted = UrlExtractor.extractFirstUrl(rawText);
    if (extracted != null) {
      listener?.call(extracted);
    }
  }
}

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('UrlExtractor.extractFirstUrl & normalizeUrlString', () {
    test('extracts Amazon mobile share payload with title and short link', () {
      const shared =
          'Deal of the day: Sony WH-1000XM5 Wireless Headphones (Black) - Limited Time! https://amzn.in/d/09xS7jW';
      expect(UrlExtractor.extractFirstUrl(shared), 'https://amzn.in/d/09xS7jW');
      expect(
        UrlExtractor.extractFirstUrl(
          'Check this on Amazon: https://a.co/d/gH2kL9m.',
        ),
        'https://a.co/d/gH2kL9m',
      );
    });

    test('preserves full Amazon URL with complex query params and fragment', () {
      const amazonUrl =
          'https://www.amazon.in/Apple-AirPods-Pro-2nd-Generation/dp/B0CHWRXH8B/ref=sr_1_3?crid=2A+B&keywords=airpods%2Cpro&qid=1700000000&th=1&psc=1#customerReviews';
      const payload =
          'Apple AirPods Pro (2nd Gen)\n$amazonUrl\nShared via Amazon';
      expect(UrlExtractor.extractFirstUrl(payload), amazonUrl);
    });

    test('preserves ! inside Flipkart share path while trimming trailing punctuation', () {
      const payload =
          'Take a look at this Laptop on Flipkart!\nhttps://dl.flipkart.com/s/!ABCdefNNN\nGrab it fast!';
      expect(
        UrlExtractor.extractFirstUrl(payload),
        'https://dl.flipkart.com/s/!ABCdefNNN',
      );
      expect(
        UrlExtractor.extractFirstUrl(
          'See: https://dl.flipkart.com/s/!ABCdefNNN!',
        ),
        'https://dl.flipkart.com/s/!ABCdefNNN',
      );
    });

    test('handles surrounding text both before and after URL', () {
      const payload =
          'Found this jacket for 40% off at https://shop.example.com/item/42?size=M — let me know what you think!';
      expect(
        UrlExtractor.extractFirstUrl(payload),
        'https://shop.example.com/item/42?size=M',
      );
    });

    test('preserves balanced parentheses in URLs and strips outer wrapper', () {
      const wikiUrl = 'https://en.wikipedia.org/wiki/IPhone_(1st_generation)';
      expect(UrlExtractor.extractFirstUrl(wikiUrl), wikiUrl);
      expect(UrlExtractor.extractFirstUrl('(see $wikiUrl).'), wikiUrl);
    });

    test(
      'strips angle brackets, quotes, CJK brackets, and square wrappers',
      () {
        const expected = 'https://store.example.com/dp/123';
        expect(UrlExtractor.extractFirstUrl('<$expected>'), expected);
        expect(UrlExtractor.extractFirstUrl('"$expected",'), expected);
        expect(UrlExtractor.extractFirstUrl("'$expected'"), expected);
        expect(UrlExtractor.extractFirstUrl('「$expected」。'), expected);
        expect(UrlExtractor.extractFirstUrl('[$expected]'), expected);
      },
    );

    test(
      'strips trailing punctuation while preserving = and / query endings',
      () {
        expect(
          UrlExtractor.extractFirstUrl(
            'Open https://shop.example.com/auth?token=abc==,',
          ),
          'https://shop.example.com/auth?token=abc==',
        );
        expect(
          UrlExtractor.extractFirstUrl(
            'Watch: https://shop.example.com/deal/123… ”',
          ),
          'https://shop.example.com/deal/123',
        );
      },
    );

    test('extracts URL when text touches https:// with no space', () {
      expect(
        UrlExtractor.extractFirstUrl('Deal:https://a.co/d/1234567'),
        'https://a.co/d/1234567',
      );
      expect(
        UrlExtractor.extractFirstUrl('Link(https://a.co/d/1234567)'),
        'https://a.co/d/1234567',
      );
    });

    test(
      'strips zero-width invisible characters around and inside payloads',
      () {
        expect(
          UrlExtractor.extractFirstUrl(
            '\uFEFFCheck\u200B https://www.amazon.com/dp/B09XS7JWHH\u200D!',
          ),
          'https://www.amazon.com/dp/B09XS7JWHH',
        );
      },
    );

    test('extracts embedded www. links without explicit scheme', () {
      expect(
        UrlExtractor.extractFirstUrl(
          'Buy now at www.amazon.com/dp/B09XS7JWHH today!',
        ),
        'https://www.amazon.com/dp/B09XS7JWHH',
      );
      expect(
        UrlExtractor.extractFirstUrl('Visit www.amazon.com?ref=deal1 now'),
        'https://www.amazon.com?ref=deal1',
      );
    });

    test(
      'handles Unicode paths, ports, encoded redirects, and query brackets',
      () {
        expect(
          UrlExtractor.extractFirstUrl(
            'Shop https://shop.example.com/café/item-1 now',
          ),
          'https://shop.example.com/caf%C3%A9/item-1',
        );
        expect(
          UrlExtractor.extractFirstUrl(
            'Go: https://store.example.com:8443/p/1?tag=a,b&next=https%3A%2F%2Fother.com%2Fx!',
          ),
          'https://store.example.com:8443/p/1?tag=a,b&next=https%3A%2F%2Fother.com%2Fx',
        );
        expect(
          UrlExtractor.extractFirstUrl(
            'Filter: https://shop.example.com/search?filter[color]=red&page=2.',
          ),
          'https://shop.example.com/search?filter%5Bcolor%5D=red&page=2',
        );
      },
    );

    test('handles uppercase scheme/host and picks first valid URL', () {
      expect(
        UrlExtractor.extractFirstUrl('HTTPS://WWW.AMAZON.COM/dp/B09XS7JWHH'),
        'https://www.amazon.com/dp/B09XS7JWHH',
      );
      expect(
        UrlExtractor.extractFirstUrl(
          'Primary https://first.example.com/p/1 and backup https://second.example.com/p/2',
        ),
        'https://first.example.com/p/1',
      );
    });

    test(
      'stops at CJK brackets and curly quotes when non-space text follows',
      () {
        expect(
          UrlExtractor.extractFirstUrl('「https://amzn.in/d/abc123」今すぐチェック'),
          'https://amzn.in/d/abc123',
        );
        expect(
          UrlExtractor.extractFirstUrl('Check “https://a.co/d/xyz”50%off'),
          'https://a.co/d/xyz',
        );
      },
    );

    test('rejects plain notes, numeric TLDs, non-HTTP schemes, and supports bare domains', () {
      expect(UrlExtractor.extractFirstUrl('Rs.500 v2.0 e.g. notes'), isNull);
      expect(UrlExtractor.extractFirstUrl('ftp://a.com/x'), isNull);
      expect(UrlExtractor.extractFirstUrl('javascript:alert(1)'), isNull);
      expect(UrlExtractor.normalizeUrlString('12.34'), isNull);
      expect(UrlExtractor.normalizeUrlString('Rs.500'), isNull);
      expect(UrlExtractor.normalizeUrlString('ftp://a.com/x'), isNull);
      expect(
        UrlExtractor.normalizeUrlString('store.example.com/item'),
        'https://store.example.com/item',
      );
    });
  });

  group('UrlExtractionInputFormatter', () {
    const formatter = UrlExtractionInputFormatter();

    test('extracts URL when pasting title + URL into empty field', () {
      const pasted =
          'Apple AirPods Pro (2nd Gen) https://amzn.in/d/abc123?ref=share!';
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(
          text: pasted,
          selection: TextSelection.collapsed(offset: pasted.length),
        ),
      );
      expect(result.text, 'https://amzn.in/d/abc123?ref=share');
      expect(result.selection, const TextSelection.collapsed(offset: 34));
    });

    test(
      'extracts URL even when shorter pasted text replaces a longer URL',
      () {
        const oldUrl =
            'https://www.amazon.com/very/long/existing/product/url/123';
        const pasted = 'Deal https://a.co/1.';
        final result = formatter.formatEditUpdate(
          const TextEditingValue(
            text: oldUrl,
            selection: TextSelection(
              baseOffset: 0,
              extentOffset: oldUrl.length,
            ),
          ),
          const TextEditingValue(
            text: pasted,
            selection: TextSelection.collapsed(offset: pasted.length),
          ),
        );
        expect(result.text, 'https://a.co/1');
        expect(result.selection, const TextSelection.collapsed(offset: 14));
      },
    );

    test('does not alter single-character typing or pure deletions', () {
      const typedBefore = 'https://shop.example.com/page';
      const typedAfter = 'https://shop.example.com/page.';
      final typedResult = formatter.formatEditUpdate(
        const TextEditingValue(
          text: typedBefore,
          selection: TextSelection.collapsed(offset: typedBefore.length),
        ),
        const TextEditingValue(
          text: typedAfter,
          selection: TextSelection.collapsed(offset: typedAfter.length),
        ),
      );
      expect(typedResult.text, typedAfter);

      const deletedAfter = 'https://shop.example.com/pag';
      final deletedResult = formatter.formatEditUpdate(
        const TextEditingValue(
          text: typedBefore,
          selection: TextSelection.collapsed(offset: typedBefore.length),
        ),
        const TextEditingValue(
          text: deletedAfter,
          selection: TextSelection.collapsed(offset: deletedAfter.length),
        ),
      );
      expect(deletedResult.text, deletedAfter);
    });

    test('leaves pasted plain text without a URL unchanged', () {
      const plain = 'Sony WH-1000XM5 Wireless Headphones';
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(
          text: plain,
          selection: TextSelection.collapsed(offset: plain.length),
        ),
      );
      expect(result.text, plain);
    });

    test('skips rewriting while Android IME composing range is active', () {
      const pasted = 'Deal https://a.co/1';
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(
          text: pasted,
          selection: TextSelection.collapsed(offset: pasted.length),
          composing: TextRange(start: 0, end: pasted.length),
        ),
      );
      expect(result.text, pasted);
    });
  });

  group('TrackUrlBottomSheet auto-clean on paste/input', () {
    testWidgets(
      'auto-cleans noisy pasted text inside TextFormField and routes to WebView',
      (tester) async {
        String? navigatedUrl;
        final router = GoRouter(
          initialLocation: '/start',
          routes: [
            GoRoute(
              path: '/start',
              builder: (context, _) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () => showTrackUrlBottomSheet(context),
                    child: const Text('Open Sheet'),
                  ),
                ),
              ),
            ),
            GoRoute(
              path: AppRoutes.webview,
              builder: (_, state) {
                navigatedUrl = state.uri.queryParameters['url'];
                return const Scaffold(body: Text('Mock WebView'));
              },
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'red',
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Open Sheet'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byType(TextFormField),
          'Apple AirPods Pro (2nd Gen) https://amzn.in/d/abc123?ref=share!',
        );
        await tester.pumpAndSettle();

        final field = tester.widget<TextFormField>(find.byType(TextFormField));
        expect(field.controller!.text, 'https://amzn.in/d/abc123?ref=share');

        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        expect(find.text('Mock WebView'), findsOneWidget);
        expect(navigatedUrl, 'https://amzn.in/d/abc123?ref=share');
      },
    );
  });

  group('TrackUpApp shared link routing', () {
    testWidgets(
      'routes initial and live shared Amazon links directly to WebView instead of AddProduct',
      (tester) async {
        await UserPreferencesRepository().setHasCompletedOnboarding(true);
        final fakeShare = _FakeShareIntentService(
          initialUrl: 'Deal of the day: Sony Headphones https://www.amazon.in/dp/B09XS7JWHH?th=1!',
        );
        final visitedPaths = <String>[];
        final webViewUrls = <String?>[];

        final testRouter = GoRouter(
          initialLocation: AppRoutes.home,
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) {
                visitedPaths.add(state.matchedLocation);
                return const Scaffold(body: Text('Mock Home'));
              },
            ),
            GoRoute(
              path: AppRoutes.addProduct,
              builder: (context, state) {
                visitedPaths.add(state.matchedLocation);
                return const Scaffold(body: Text('Add Product'));
              },
            ),
            GoRoute(
              path: AppRoutes.webview,
              builder: (context, state) {
                visitedPaths.add(state.matchedLocation);
                final url = state.uri.queryParameters['url'];
                webViewUrls.add(url);
                return Scaffold(body: Text('Mock WebView: $url'));
              },
            ),
          ],
        );
        addTearDown(testRouter.dispose);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWith((ref) {
                final db = AppDatabase(NativeDatabase.memory());
                ref.onDispose(db.close);
                return db;
              }),
              shareIntentServiceProvider.overrideWithValue(fakeShare),
              routerProvider.overrideWithValue(testRouter),
            ],
            child: const TrackUpApp(),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          webViewUrls,
          contains('https://www.amazon.in/dp/B09XS7JWHH?th=1'),
        );
        expect(
          find.text('Mock WebView: https://www.amazon.in/dp/B09XS7JWHH?th=1'),
          findsOneWidget,
        );
        expect(visitedPaths, isNot(contains(AppRoutes.addProduct)));

        // Verify live incoming share while app is open also pushes WebView directly.
        fakeShare.emitSharedText(
          'Look at this: https://dl.flipkart.com/s/!XYZ987',
        );
        await tester.pumpAndSettle();

        expect(
          find.text('Mock WebView: https://dl.flipkart.com/s/!XYZ987'),
          findsOneWidget,
        );
        expect(webViewUrls, contains('https://dl.flipkart.com/s/!XYZ987'));
        expect(visitedPaths, isNot(contains(AppRoutes.addProduct)));

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
      },
    );
  });
}
