{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

{assign var="increment_icon" value="plus"}
{assign var="decrement_icon" value="minus"}
{assign var="submit_icon" value="check"}
{assign var="cancel_icon" value="x"}
{assign var="increment_label" value={l s='Increase quantity of %product_name%' sprintf=['%product_name%' => $product.name] d='Shop.Theme.Actions'}}
{assign var="decrement_label" value={l s='Decrease quantity of %product_name%' sprintf=['%product_name%' => $product.name] d='Shop.Theme.Actions'}}
{assign var="quantity_label" value={l s='Change quantity of %product_name%' sprintf=['%product_name%' => $product.name] d='Shop.Theme.Actions'}}

{* The spin button placement for RTL should be same as LTR *}
{* To fix mirroring by CSS need to place them in reverse for RTL *}
{* .spinner-border stays as the hook theme.js toggles; the look comes from .m4p-loader *}
{if $language.is_rtl}
  {assign var="prepend" value=["button"=>"increment", "icon"=>$increment_icon, "confirm_icon"=>$submit_icon]}
  {assign var="append" value=["button"=>"decrement", "icon"=>$decrement_icon, "confirm_icon"=>$cancel_icon]}
{else}
  {assign var="prepend" value=["button"=>"decrement", "icon"=>$decrement_icon, "confirm_icon"=>$cancel_icon]}
  {assign var="append" value=["button"=>"increment", "icon"=>$increment_icon, "confirm_icon"=>$submit_icon]}
{/if}

{assign var="current_val" value=1}
{if isset($attributes.value)}{assign var="current_val" value=$attributes.value}{/if}
{assign var="min_val" value=1}
{if isset($attributes.min)}{assign var="min_val" value=$attributes.min}{/if}
{assign var="max_val" value=1000000}
{if isset($attributes.max)}{assign var="max_val" value=$attributes.max}{/if}

<div class="quantity-button__group input-group">
  <button aria-label="{$decrement_label}" class="btn {$prepend.button} btn-square-icon js-{$prepend.button}-button" type="button" id="decrement_button_{$product.id_product}" {if $current_val <= $min_val}disabled{/if}>
    {include file='_partials/icon.tpl' icon=$prepend.icon icon_size=18}
    {include file='_partials/icon.tpl' icon=$prepend.confirm_icon icon_size=18 icon_class='confirmation d-none'}
    <span class="m4p-loader spinner-border d-none" aria-hidden="true"></span>
  </button>

  <input
    {foreach $attributes as $key=>$value}
      {$key}="{$value}"
    {/foreach}
    {if !isset($attributes.id)}id="quantity_input_{$product.id_product}"{/if}
    {if !isset($attributes.class)}class="form-control"{/if}
    {if !isset($attributes.name)}name="qty"{/if}
    {if !isset($attributes['aria-label'])}aria-label="{$quantity_label}"{/if}
    {if !isset($attributes.type)}type="text"{/if}
    {if !isset($attributes.inputmode)}inputmode="numeric"{/if}
    {if !isset($attributes.pattern)}pattern="[0-9]+"{/if}
    {if !isset($attributes.value)}value="1"{/if}
    {if !isset($attributes.min)}min="1"{/if}
  >

  <button aria-label="{$increment_label}" class="btn {$append.button} btn-square-icon js-{$append.button}-button" type="button" id="increment_button_{$product.id_product}" {if $current_val >= $max_val}disabled{/if}>
    {include file='_partials/icon.tpl' icon=$append.icon icon_size=18}
    {include file='_partials/icon.tpl' icon=$append.confirm_icon icon_size=18 icon_class='confirmation d-none'}
    <span class="m4p-loader spinner-border d-none" aria-hidden="true"></span>
  </button>
</div>
