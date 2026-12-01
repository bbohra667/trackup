// Auto-detects confidence-ranked candidate price configs across the active page.
// Also used during structural re-anchoring with an optional saved /*CONFIG_JSON*/.
var savedConfig = /*CONFIG_JSON*/;
var ldInfo = tuReadJsonLd();
var byPriceKey = {};
var candidates = [];
var seenNodes = [];

var noiseLineRx = /^\s*(?:you\s+save|save\s+|emi\s|no[- ]cost\s+emi|free\s+(?:shipping|delivery)\s+over|only\s+\d+\s+left|\d+%\s*off)\b/i;

var nodes = tuQueryAllDeep(document, 'span, div, p, b, strong, ins, bdi, data, td, h1, h2, h3, h4, em, li, mark, dd, output');
for (var i = 0; i < nodes.length && candidates.length < 60; i++) {
  var el = nodes[i];
  if (!tuIsVisible(el)) continue;
  if (tuInOtherProductBlock(el) || tuInForeignProductLink(el) || tuInUnselectedOption(el)) continue;
  if (tuIsStruck(el)) continue;
  if (/a-text-price/i.test(tuClass(el))) continue;

  var directText = tuSiblingCents(el, tuSaleText(el));
  if (!directText || directText.length > 85) continue;
  if (noiseLineRx.test(directText)) continue;

  var tokens = tuPriceTokens(directText).filter(function (t) { return t.marked && !t.unit && !t.savings; });
  if (tokens.length === 0) continue;
  if (tuUnitBeside(el, tokens[0].raw)) continue;

  var owner = tuDeepestOwner(el, tokens[0].raw);
  if (seenNodes.indexOf(owner) !== -1) continue;
  seenNodes.push(owner);

  var parsed = tuParsePrice(tokens[0].raw);
  if (!isFinite(parsed) || parsed <= 0) continue;

  var rect = owner.getBoundingClientRect();
  var fontSize = 14;
  try {
    fontSize = parseFloat(window.getComputedStyle(owner).fontSize) || 14;
  } catch (_) {}

  var rank = 40;
  if (rect.top >= 0 && rect.top < 750) rank += 18;
  if (fontSize >= 18) rank += 14;
  if (/price|amount|big-pr/i.test(tuClass(owner)) || /price/i.test(owner.id || '')) rank += 12;
  var ldVal = ldInfo ? tuParsePrice(ldInfo.price) : NaN;
  if (isFinite(ldVal) && ldVal > 0) {
    if (Math.abs(parsed - ldVal) / ldVal <= 0.02) rank += 22;
  }
  if (savedConfig && savedConfig.price) {
    var oldVal = tuParsePrice(savedConfig.price);
    if (isFinite(oldVal) && oldVal > 0) {
      var diff = Math.abs(parsed - oldVal) / oldVal;
      if (diff <= 0.30) rank += 20;
    }
  }
  if (/(?:\bemi\b|\/mo\b|per\s+month|installment)/i.test(directText)) rank -= 30;

  var clampedRank = Math.max(10, Math.min(99, rank));
  var priceKey = String(Math.round(parsed * 100));
  var prevIdx = byPriceKey[priceKey];
  var cfg = tuBuildPriceConfig(owner, clampedRank);
  cfg._rank = clampedRank;

  if (prevIdx !== undefined) {
    if ((candidates[prevIdx]._rank || 0) < clampedRank) {
      candidates[prevIdx] = cfg;
    }
  } else {
    byPriceKey[priceKey] = candidates.length;
    candidates.push(cfg);
  }
}

candidates.sort(function (a, b) { return (b._rank || 0) - (a._rank || 0); });
for (var k = 0; k < candidates.length; k++) {
  delete candidates[k]._rank;
}

window.__trackupDetectedConfigs__ = candidates.slice(0, 8);
return JSON.stringify(window.__trackupDetectedConfigs__);
