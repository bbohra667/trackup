// Resolves the primary product image URL via meta tags, JSON-LD, or largest visible image.
(function () {
  var metaSelectors = [
    'meta[property="og:image"]',
    'meta[property="og:image:secure_url"]',
    'meta[name="twitter:image"]',
    'meta[itemprop="image"]'
  ];
  for (var i = 0; i < metaSelectors.length; i++) {
    var m = document.querySelector(metaSelectors[i]);
    var url = m ? (m.getAttribute('content') || m.getAttribute('src') || '').trim() : '';
    if (url && /^https?:\/\//i.test(url)) return url;
  }

  var scripts = document.querySelectorAll('script[type="application/ld+json"]');
  for (var s = 0; s < scripts.length; s++) {
    try {
      var parsed = JSON.parse(scripts[s].textContent || '{}');
      var list = Array.isArray(parsed) ? parsed : [parsed];
      for (var k = 0; k < list.length; k++) {
        var img = list[k] && list[k].image;
        if (typeof img === 'string' && /^https?:\/\//i.test(img)) return img;
        if (Array.isArray(img) && img.length && typeof img[0] === 'string') return img[0];
      }
    } catch (_) {}
  }

  var imgs = document.querySelectorAll('img');
  var bestUrl = '';
  var bestArea = 0;
  for (var idx = 0; idx < imgs.length; idx++) {
    var im = imgs[idx];
    var src = (im.currentSrc || im.getAttribute('src') || '').trim();
    if (!src || src.indexOf('data:') === 0) continue;
    try {
      var r = im.getBoundingClientRect();
      var area = r.width * r.height;
      if (r.width >= 120 && r.height >= 120 && area > bestArea) {
        bestArea = area;
        bestUrl = new URL(src, location.href).href;
      }
    } catch (_) {}
  }
  return bestUrl;
})();
