{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * @param array $products
 * @param array $banner optional ['after' => products before it, 'html' => markup] (m4p_listingbanner)
 *}
{$bannerAfter = $banner.after|default:0|intval}
<div class="products">
  {foreach from=$products item='product' key='position' name='productlist'}
    {include file='catalog/_partials/miniatures/product.tpl' product=$product position=$position}
    {if $bannerAfter && $smarty.foreach.productlist.iteration == $bannerAfter}
      {$banner.html nofilter}
    {/if}
  {/foreach}
</div>
