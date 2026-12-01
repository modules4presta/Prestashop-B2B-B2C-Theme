{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Composition and allergens card ($m4p_product.composition, features chosen in M4P Core › Product page: content cards).
 *}
<div class="product-comp">
  {if !empty($composition.ingredients.value)}
    <p class="product-comp__ingredients"><b>{$composition.ingredients.label|escape:'html':'UTF-8'}:</b> {$composition.ingredients.value|escape:'html':'UTF-8'}</p>
  {/if}
  {if !empty($composition.allergens.items) || !empty($composition.free_from.value)}
    <div class="product-comp__allergens">
      {if !empty($composition.allergens.items)}
        <p class="product-comp__title">{$composition.allergens.label|escape:'html':'UTF-8'}</p>
        <ul class="product-comp__tags">
          {foreach $composition.allergens.items as $allergen}
            <li class="m4p-label">{$allergen|escape:'html':'UTF-8'}</li>
          {/foreach}
        </ul>
      {/if}
      {if !empty($composition.free_from.value)}
        <p class="product-comp__free">{$composition.free_from.label|escape:'html':'UTF-8'}: {$composition.free_from.value|escape:'html':'UTF-8'}</p>
      {/if}
    </div>
  {/if}
</div>
