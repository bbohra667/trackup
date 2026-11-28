// Point-pick selector capture at viewport coordinates (/*POINT_X*/, /*POINT_Y*/).
var x = /*POINT_X*/;
var y = /*POINT_Y*/;
var target = document.elementFromPoint(x, y);
if (!target) {
  return null;
}

var rawText = (target.textContent || '').trim();
var token = tuPriceToken(rawText);
var owner = token ? tuDeepestOwner(target, token) : target;
var finalToken = tuPriceToken((owner.textContent || '').trim());
if (!finalToken) {
  return null;
}

var config = tuBuildPriceConfig(owner);
var json = JSON.stringify(config);
tuEmitSelected(json);
return json;
