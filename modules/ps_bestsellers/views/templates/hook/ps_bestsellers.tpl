{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{* Hosts the home product tabs: ps_specials and ps_newproducts are not hooked
   to displayHome, their widgets render the other two panels here. *}
{capture name='homeTabSpecials'}{widget name='ps_specials'}{/capture}
{capture name='homeTabNew'}{widget name='ps_newproducts'}{/capture}
{$hasSpecials = $smarty.capture.homeTabSpecials|trim != ''}
{$hasNew = $smarty.capture.homeTabNew|trim != ''}

<section class="home-tabs container" aria-labelledby="home-tabs-title" data-rail-scope>
  <input class="home-tabs__input" type="radio" name="home-tabs" id="home-tab-best" checked>
  {if $hasSpecials}<input class="home-tabs__input" type="radio" name="home-tabs" id="home-tab-specials">{/if}
  {if $hasNew}<input class="home-tabs__input" type="radio" name="home-tabs" id="home-tab-new">{/if}

  <h2 class="home-tabs__title" id="home-tabs-title">{l s='Products' d='Shop.Theme.Catalog'}</h2>
  <div class="home-tabs__tabs">
    <label class="home-tabs__tab" for="home-tab-best">{l s='Most ordered' d='Shop.Theme.Catalog'}</label>
    {if $hasSpecials}<label class="home-tabs__tab" for="home-tab-specials">{l s='Promotions' d='Shop.Theme.Catalog'}</label>{/if}
    {if $hasNew}<label class="home-tabs__tab" for="home-tab-new">{l s='New arrivals' d='Shop.Theme.Catalog'}</label>{/if}
    <span class="rail-tabs__ind" aria-hidden="true"></span>
  </div>
  {include file='components/rail-controls.tpl'}

  {include file='components/home-tabs-panel.tpl' tab_id='best' tab_link=$allBestSellers tab_label={l s='Most ordered' d='Shop.Theme.Catalog'}}
  {$smarty.capture.homeTabSpecials nofilter}
  {$smarty.capture.homeTabNew nofilter}
</section>
