// Interactive tap-to-select overlay for choosing any price element on a page.
if (!window.__trackupTapPickerActive__) {
  window.__trackupTapPickerActive__ = true;

  var highlightBox = document.createElement('div');
  highlightBox.id = '__trackup_picker_box__';
  highlightBox.style.cssText =
    'position:fixed;pointer-events:none;z-index:2147483646;' +
    'border:2.5px solid #DE5C53;background:rgba(222,92,83,0.16);' +
    'border-radius:8px;transition:all 90ms ease-out;display:none;';
  document.documentElement.appendChild(highlightBox);

  function showBoxFor(el) {
    if (!el || el.nodeType !== 1) return;
    try {
      var r = el.getBoundingClientRect();
      highlightBox.style.display = 'block';
      highlightBox.style.top = (r.top - 3) + 'px';
      highlightBox.style.left = (r.left - 3) + 'px';
      highlightBox.style.width = (r.width + 6) + 'px';
      highlightBox.style.height = (r.height + 6) + 'px';
    } catch (_) {}
  }

  function handleSelectionEvent(ev) {
    if (!window.__trackupTapPickerActive__) return;
    var path = ev.composedPath ? ev.composedPath() : null;
    var target = (path && path.length) ? path[0] : ev.target;
    if (!target || target.id === '__trackup_picker_box__') return;

    var cleanText = tuSiblingCents(target, tuSaleText(target) || (target.textContent || '').trim());
    var token = tuPriceToken(cleanText);
    if (!token) {
      return;
    }

    ev.preventDefault();
    ev.stopPropagation();
    if (ev.stopImmediatePropagation) ev.stopImmediatePropagation();

    var owner = tuDeepestOwner(target, token);
    showBoxFor(owner);

    var cfg = tuBuildPriceConfig(owner, 95);
    tuEmitSelected(JSON.stringify(cfg));
  }

  window.__trackupTapHandler__ = handleSelectionEvent;
  document.addEventListener('click', handleSelectionEvent, true);
}
