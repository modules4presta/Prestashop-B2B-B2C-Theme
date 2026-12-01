<div
  class="js-product-details specs__table"
  data-product="{$product.embedded_attributes|json_encode}"
>
  <ul class="details__list">
    {* The brand heads the buy column and the reference stands under the product name. *}
    {block name='product_reference'}{/block}

    {block name='product_specific_references'}
      {if !empty($product.specific_references)}
        {foreach from=$product.specific_references item=reference key=key}
          <li class="details__item details__item--{$key|classname}">
            <div class="details__left">
              <span class="details__title">{$key}</span>
            </div>

            <div class="details__right">
              <span>{$reference}</span>
            </div>
          </li>
        {/foreach}
      {/if}
    {/block}

    {block name='product_features'}
      {if $product.grouped_features}
        {$shownAbove = $m4p_product.shown|default:[]}
        {foreach from=$product.grouped_features item=feature}
          {if in_array($feature.id_feature, $shownAbove)}{continue}{/if}
          <li class="details__item details__item--feature">
            <div class="details__left">
              <span class="details__title">{$feature.name}</span>
            </div>

            <div class="details__right">
              <span>{$feature.value|escape:'htmlall'|nl2br nofilter}</span>
            </div>
          </li>
        {/foreach}
      {/if}
    {/block}
    {block name='product_tax_rate'}
      {if $product.rate > 0}
        <li class="details__item details__item--tax">
          <div class="details__left">
            <span class="details__title">{l s='VAT rate' d='Shop.Theme.Catalog'}</span>
          </div>

          <div class="details__right">
            <span>{$product.rate|floatval}%</span>
          </div>
        </li>
      {/if}
    {/block}
    {block name='product_quantities'}
      {if $product.show_quantities}
        <li class="details__item details__item--quantities">
          <div class="details__left">
            <span class="details__title">{l s='In stock' d='Shop.Theme.Catalog'}</span>
          </div>

          <div class="details__right">
            <span data-stock="{$product.quantity}" data-allow-oosp="{$product.allow_oosp}">{if !empty($m4p_product.unit)}{$product.quantity|m4p_units:$m4p_product.unit}{else}{$product.quantity} {l s='pcs.' d='Shop.Theme.Catalog'}{/if}</span>
          </div>
        </li>
      {/if}
    {/block}
    {block name='product_availability_date'}
      {if $product.availability_date}
        <li class="details__item details__item--availability-date">
          <div class="details__left">
            <span class="details__title">{l s='Availability date' d='Shop.Theme.Catalog'}</span>
          </div>

          <div class="details__right">
            <span>{$product.availability_date}</span>
          </div>
        </li>
      {/if}
    {/block}
    {block name='product_condition'}
      {if $product.condition}
        <li class="details__item details__item--condition">
          <div class="details__left">
            <span class="details__title">{l s='Condition' d='Shop.Theme.Catalog'}</span>
          </div>

          <div class="details__right">
            <span>{$product.condition.label}</span>
          </div>
        </li>
      {/if}
    {/block}
  </ul>
</div>
