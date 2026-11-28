// Reads auto-detected price configs and cleans up interactive overlays when requested.
(function () {
  if (window.__trackupTapHandler__) {
    document.removeEventListener('click', window.__trackupTapHandler__, true);
    window.__trackupTapPickerActive__ = false;
  }
  var box = document.getElementById('__trackup_picker_box__');
  if (box && box.parentNode) box.parentNode.removeChild(box);
  var badges = document.querySelectorAll('.__trackup_auto_badge__');
  for (var i = 0; i < badges.length; i++) {
    if (badges[i].parentNode) badges[i].parentNode.removeChild(badges[i]);
  }
  return window.__trackupDetectedConfigs__ || null;
})();
