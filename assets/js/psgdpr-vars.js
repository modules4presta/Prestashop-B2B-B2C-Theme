/**
 * psgdpr's front.js reads these globals on the "My data" page; the module set them with an inline script, which the
 * theme does not use. Values come from data-* of this script tag (modules/psgdpr/.../customerPersonalData.tpl).
 */
(function () {
  'use strict';

  var script = document.currentScript;
  window.psgdpr_front_controller = script.getAttribute('data-front-controller') || '';
  window.psgdpr_id_customer = script.getAttribute('data-id-customer') || '';
})();
