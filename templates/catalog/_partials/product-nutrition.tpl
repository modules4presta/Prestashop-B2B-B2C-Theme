{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Nutrition table ($m4p_product.nutrition): rows in the order of the features, "of which" rows indented.
 *}
<table class="product-dt">
  {if !empty($nutrition.basis)}
    <caption>{l s='Nutrition per %basis%' sprintf=['%basis%' => $nutrition.basis|escape:'html':'UTF-8'] d='Shop.Theme.Catalog'}</caption>
  {/if}
  <tbody>
    {foreach $nutrition.rows as $row}
      <tr{if $row.sub} class="is-sub"{/if}>
        <th scope="row">{$row.label|escape:'html':'UTF-8'}</th>
        <td>{$row.value|escape:'html':'UTF-8'}</td>
      </tr>
    {/foreach}
  </tbody>
</table>
