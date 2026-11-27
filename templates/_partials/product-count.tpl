{**
 * Number of products with the Polish plural form: 1 produkt, 2–4 produkty, 5+ produktów.
 *
 * @param int $count
 *}
{strip}
{$n = $count|intval}
{if $n == 1}
  {l s='1 product' d='Shop.Theme.Catalog'}
{elseif $n % 10 >= 2 && $n % 10 <= 4 && ($n % 100 < 12 || $n % 100 > 14)}
  {l s='%count% products (2–4)' sprintf=['%count%' => $n] d='Shop.Theme.Catalog'}
{else}
  {l s='%count% products (5+)' sprintf=['%count%' => $n] d='Shop.Theme.Catalog'}
{/if}
{/strip}
