// Highlights auto-detected price candidates on the active page.
(function () {
  var existing = document.querySelectorAll('.__trackup_auto_badge__');
  for (var r = 0; r < existing.length; r++) {
    if (existing[r].parentNode) existing[r].parentNode.removeChild(existing[r]);
  }

  var configs = window.__trackupDetectedConfigs__ || [];
  for (var i = 0; i < configs.length && i < 4; i++) {
    var cfg = configs[i];
    var selectors = Array.isArray(cfg.cssSelectors) ? cfg.cssSelectors : [];
    var el = null;
    for (var s = 0; s < selectors.length && !el; s++) {
      try {
        el = document.querySelector(selectors[s]);
      } catch (_) {}
    }
    if (!el || !el.getBoundingClientRect) continue;
    var rect = el.getBoundingClientRect();
    if (rect.width <= 0 || rect.height <= 0) continue;

    var outline = document.createElement('div');
    outline.className = '__trackup_auto_badge__';
    outline.style.cssText =
      'position:fixed;pointer-events:none;z-index:2147483645;' +
      'border:2px dashed #00A291;background:rgba(0,162,145,0.10);border-radius:8px;';
    outline.style.top = (rect.top - 2) + 'px';
    outline.style.left = (rect.left - 2) + 'px';
    outline.style.width = (rect.width + 4) + 'px';
    outline.style.height = (rect.height + 4) + 'px';
    document.documentElement.appendChild(outline);
  }
})();
