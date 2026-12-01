/**
 * Toggles product listing view between grid and list
 */
export default function initListingView() {
  const applyView = () => {
    const viewBtns = document.querySelectorAll('.js-view-btn');
    const productList = document.querySelector('#js-product-list .products');

    if (!productList) {
      return;
    }

    const savedView = localStorage.getItem('m4p_listing_view');
    if (savedView === 'list') {
      productList.classList.add('products--list');
      viewBtns.forEach(b => {
        b.classList.remove('is-active');
        b.setAttribute('aria-pressed', 'false');
        if (b.getAttribute('data-view') === 'list') {
          b.classList.add('is-active');
          b.setAttribute('aria-pressed', 'true');
        }
      });
    }
  };

  // Delegacja zdarzeń do kliknięć na body (działa po przeładowaniu AJAX-owym)
  document.body.addEventListener('click', (e) => {
    const btn = (e.target as Element).closest('.js-view-btn');
    if (btn) {
      e.preventDefault();
      
      const targetView = btn.getAttribute('data-view');
      const viewBtns = document.querySelectorAll('.js-view-btn');
      const productList = document.querySelector('#js-product-list .products');
      
      if (!productList) return;

      viewBtns.forEach(b => {
        b.classList.remove('is-active');
        b.setAttribute('aria-pressed', 'false');
      });
      btn.classList.add('is-active');
      btn.setAttribute('aria-pressed', 'true');

      if (targetView === 'list') {
        productList.classList.add('products--list');
        localStorage.setItem('m4p_listing_view', 'list');
      } else {
        productList.classList.remove('products--list');
        localStorage.setItem('m4p_listing_view', 'grid');
      }
    }
  });

  // Aplikuj widok na start
  applyView();

  // @ts-ignore
  if (typeof prestashop !== 'undefined') {
    // @ts-ignore
    prestashop.on('updateProductList', () => {
      applyView(); // Reaplikuj widok po przeładowaniu ajaxowym (np. zmiana strony, filtry)
    });
  }
}
