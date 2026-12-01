{**
 * 2007-2017 PrestaShop
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Open Software License (OSL 3.0)
 * that is bundled with this package in the file LICENSE.txt.
 * It is also available through the world-wide-web at this URL:
 * http://opensource.org/licenses/osl-3.0.php
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to http://www.prestashop.com for more information.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright 2007-2017 PrestaShop SA
 * @license   http://opensource.org/licenses/osl-3.0.php Open Software License (OSL 3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}
{block name='cart_summary_product_line'}
  {$sumUnit = $m4p_cart.lines[$product.id_product].unit|default:''}
  <span class="m4p-ordsum__image">
    {if $product.default_image}
      <picture>
        {if !empty($product.default_image.bySize.cart_default.sources.webp)}<source srcset="{$product.default_image.bySize.cart_default.sources.webp}" type="image/webp">{/if}
        <img src="{$product.default_image.bySize.cart_default.url|default:$product.default_image.small.url}" alt="" width="44" height="44" loading="lazy">
      </picture>
    {/if}
  </span>
  <span class="m4p-ordsum__name">
    {$product.name|m4p_nbsp|escape:'html':'UTF-8'}
    <small>{if $sumUnit}{$product.quantity|m4p_units:$sumUnit}{else}{$product.quantity}{/if}{foreach from=$product.attributes key="attribute" item="value"} | {$value}{/foreach}</small>
  </span>
  <b class="m4p-ordsum__value">{$product.total}</b>
{/block}
