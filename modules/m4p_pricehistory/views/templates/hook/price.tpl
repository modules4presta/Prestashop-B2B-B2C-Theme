{* Theme override: same markup as the module, but without the module's inline
   style attributes (config-driven colors). Styling lives in the theme CSS
   (layout/product.css → .m4p_pricehistory) so the omnibus blends into the
   surrounding prices card. *}
<span class="m4p_pricehistory">{l s='Lowest price in the %days% days before the discount:' sprintf=['%days%' => $m4p_pricehistory_days] d='Shop.Theme.Catalog'} <span class="m4p_pricehistory_lowest">{$m4p_pricehistory_lowest}</span></span>
