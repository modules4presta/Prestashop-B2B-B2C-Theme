{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{extends 'customer/page.tpl'}

{block name='page_title'}
  {if $accCompany|default:false}
    {l s='Company details and login' d='Shop.Theme.Customeraccount'}
  {else}
    {l s='Personal details and login' d='Shop.Theme.Customeraccount'}
  {/if}
{/block}

{block name='page_content'}
  <div class="m4p-dash__panel m4p-idf">
    {render file='customer/_partials/customer-form.tpl' ui=$customer_form}
  </div>
{/block}
