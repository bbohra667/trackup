import 'package:material_ui/material_ui.dart';

import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';

/// Searchable modal bottom sheet for selecting among all 54 supported
/// currencies.
Future<String?> showCurrencyPickerSheet(
  BuildContext context, {
  required String selectedCode,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => _CurrencyPickerSheet(selectedCode: selectedCode),
  );
}

class _CurrencyPickerSheet extends StatefulWidget {
  const _CurrencyPickerSheet({required this.selectedCode});

  final String selectedCode;

  @override
  State<_CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<_CurrencyPickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final normalized = _query.trim().toLowerCase();
    final filtered = SupportedCurrencies.all.where((currency) {
      if (normalized.isEmpty) return true;
      return currency.code.toLowerCase().contains(normalized) ||
          currency.name.toLowerCase().contains(normalized) ||
          currency.symbol.toLowerCase().contains(normalized);
    }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.78,
      minChildSize: 0.5,
      maxChildSize: 0.94,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                autofocus: false,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded),
                  hintText: 'Search 54 currencies (USD, EUR, PKR...)',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => setState(() => _query = val),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final currency = filtered[index];
                  final selected = currency.code == widget.selectedCode;
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        currency.symbol,
                        style: context.expressiveText.labelMedium,
                      ),
                    ),
                    title: Text('${currency.code} — ${currency.name}'),
                    trailing: selected
                        ? Icon(
                            Icons.check_circle_rounded,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(currency.code),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
