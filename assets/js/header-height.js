/**
 * Publishes the height of the sticky #header as the --header-h custom property
 * on <html> and as the m4p:header-resize event, so sticky elements and scroll
 * offsets follow the demo bar, the menu and the breakpoint without constants.
 * Publishes the width of the scrollbar as --sbw as well: 100vw counts it in, so
 * a full-bleed element sized from vw alone hangs over the document's edge.
 * Loaded deferred outside the interaction-delayed bundle.
 */
(function () {
  'use strict';

  var header = document.getElementById('header');
  var height = 0;

  // 100vw minus the page width: browsers that leave the stable gutter out of vw already give 0.
  // The header is measured with the probe already in place, so both reads share one layout.
  function measure() {
    var probe = document.createElement('div');
    probe.style.cssText = 'position:absolute;top:0;left:0;width:100vw;height:0;visibility:hidden';
    document.body.appendChild(probe);
    height = header ? Math.round(header.getBoundingClientRect().height) : 0;
    var vw = probe.getBoundingClientRect().width;
    var scrollbar = Math.max(0, vw - document.documentElement.getBoundingClientRect().width);
    probe.remove();
    return scrollbar;
  }

  function publish() {
    var scrollbar = measure();
    document.documentElement.style.setProperty('--header-h', height + 'px');
    document.documentElement.style.setProperty('--sbw', scrollbar + 'px');
    document.dispatchEvent(new CustomEvent('m4p:header-resize', { detail: { height: height } }));
  }

  window.m4pHeader = {
    height: function () { return height; }
  };

  publish();

  if (header && 'ResizeObserver' in window) {
    new ResizeObserver(function () {
      if (Math.round(header.getBoundingClientRect().height) !== height) {
        publish();
      }
    }).observe(header);
  }
})();
