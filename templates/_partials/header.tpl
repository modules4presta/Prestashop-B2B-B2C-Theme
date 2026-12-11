{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$hd = $m4p_header|default:[]}
{$hdLogged = $customer.is_logged}
{$hdMark = (isset($m4p_logo_mark) && $m4p_logo_mark) ? $m4p_logo_mark : ''}
{$hdFold = $hd.compact && ($hd.search_fold|default:true)}

{block name='header_banner'}
  {hook h='displayBanner'}
{/block}

{block name='header_nav'}
  <div class="hd{if $hdFold} hd--fold{/if}" id="m4p-hd" data-m4p-header{if $hd.compact} data-compact{/if} data-after-add="{$hd.after_add|default:'minicart'}" data-added-label="{l s='Added to the cart' d='Shop.Theme.Checkout'}">
    {if $hd.strip}
      <div class="hd-cut">
        <div class="hd-wrap">
          {if $hdLogged}
            <span class="hd-msg">
              {include file='_partials/icon.tpl' icon='clock' icon_size=18}
              {l s='Delivery' d='Shop.Theme.Global'} <strong>{$hd.delivery_day|escape:'html':'UTF-8'}</strong> – {l s='orders until %cutoff%,' sprintf=['%cutoff%' => $hd.cutoff|escape:'html':'UTF-8'] d='Shop.Theme.Global'}
              <span class="hd-timer" data-m4p-deadline="{$hd.deadline|intval}" data-m4p-now="{$smarty.now|intval}"
                data-m4p-left-hm="{l s='[1]%hours% h %minutes% min[/1] left' d='Shop.Theme.Global'}"
                data-m4p-left-m="{l s='[1]%minutes% min[/1] left' d='Shop.Theme.Global'}">{if $hd.hours_left > 0}{l s='[1]%hours% h %minutes% min[/1] left' sprintf=['%hours%' => $hd.hours_left|intval, '%minutes%' => $hd.minutes_left|intval, '[1]' => '<b class="m4p-countdown__time">', '[/1]' => '</b>'] d='Shop.Theme.Global'}{else}{l s='[1]%minutes% min[/1] left' sprintf=['%minutes%' => $hd.minutes_left|intval, '[1]' => '<b class="m4p-countdown__time">', '[/1]' => '</b>'] d='Shop.Theme.Global'}{/if}</span>
            </span>
          {else}
            <span class="hd-msg">
              {include file='_partials/icon.tpl' icon='truck' icon_size=18}
              {$hd.strip_guest|escape:'html':'UTF-8'}
            </span>
          {/if}
          {if $hd.phone}
            <a class="hd-tel" data-cta-placement="header" data-cta-kind="link" data-cta-trigger="static" data-cta-channel="phone" href="tel:{$hd.phone_href|escape:'html':'UTF-8'}">
              {include file='_partials/icon.tpl' icon='phone' icon_size=18}
              <span>{l s='Sales department' d='Shop.Theme.Global'}</span> {$hd.phone|escape:'html':'UTF-8'}
            </a>
          {/if}
          <div class="hd-loc">{widget name='ps_languageselector'}{widget name='ps_currencyselector'}</div>
        </div>
        <div class="hd-cut-m">
          <div class="hd-cut-row">
          <button type="button" class="hd-cut-t" aria-expanded="false" aria-controls="m4p-cut-p">
            {if $hdLogged}
              {include file='_partials/icon.tpl' icon='clock' icon_size=18}
              <span class="hd-cut-s">
                {l s='Delivery' d='Shop.Theme.Global'} <strong>{$hd.delivery_day_short|escape:'html':'UTF-8'}</strong><span class="hd-sep"> – </span><span class="hd-timer" data-m4p-deadline="{$hd.deadline|intval}" data-m4p-now="{$smarty.now|intval}"
                  data-m4p-left-hm="{l s='[1]%hours% h %minutes% min[/1] left' d='Shop.Theme.Global'}"
                  data-m4p-left-m="{l s='[1]%minutes% min[/1] left' d='Shop.Theme.Global'}">{if $hd.hours_left > 0}{l s='[1]%hours% h %minutes% min[/1] left' sprintf=['%hours%' => $hd.hours_left|intval, '%minutes%' => $hd.minutes_left|intval, '[1]' => '<b class="m4p-countdown__time">', '[/1]' => '</b>'] d='Shop.Theme.Global'}{else}{l s='[1]%minutes% min[/1] left' sprintf=['%minutes%' => $hd.minutes_left|intval, '[1]' => '<b class="m4p-countdown__time">', '[/1]' => '</b>'] d='Shop.Theme.Global'}{/if}</span>
              </span>
            {else}
              {include file='_partials/icon.tpl' icon='truck' icon_size=18}
              <span class="hd-cut-s">{l s='Orders until %cutoff% – next-day delivery' sprintf=['%cutoff%' => $hd.cutoff|escape:'html':'UTF-8'] d='Shop.Theme.Global'}</span>
            {/if}
            {include file='_partials/icon.tpl' icon='chevron-down' icon_size=18 icon_class='hd-cut-c'}
          </button>
          <div class="hd-loc">{widget name='ps_languageselector'}{widget name='ps_currencyselector'}</div>
          </div>
          <div class="hd-cut-p" id="m4p-cut-p" hidden>
            <p>
              {if $hdLogged}
                {l s='Delivery %day% for orders placed by %cutoff%.' sprintf=['%day%' => $hd.delivery_day|escape:'html':'UTF-8', '%cutoff%' => $hd.cutoff|escape:'html':'UTF-8'] d='Shop.Theme.Global'}
              {else}
                {$hd.strip_guest|escape:'html':'UTF-8'}
              {/if}
            </p>
            {if $hd.phone}
              <a class="hd-cut-tel" data-cta-placement="header" data-cta-kind="link" data-cta-trigger="static" data-cta-channel="phone" href="tel:{$hd.phone_href|escape:'html':'UTF-8'}">
                {include file='_partials/icon.tpl' icon='phone' icon_size=18}
                {l s='Sales department' d='Shop.Theme.Global'} {$hd.phone|escape:'html':'UTF-8'}
              </a>
            {/if}
          </div>
        </div>
      </div>
    {/if}

    <div class="hd-main">
      <div class="hd-wrap hd-row">
        <button class="hd-burger" type="button" aria-expanded="false" aria-controls="m4p-dw" aria-label="{l s='Menu' d='Shop.Theme.Global'}" title="{l s='Menu' d='Shop.Theme.Global'}">
          {include file='_partials/icon.tpl' icon='menu' icon_size=22}
        </button>

        <a class="hd-logo{if $hdMark} hd-logo--mark{/if}" href="{$urls.pages.index}">
          <img class="hd-logo-d" src="{$shop.logo_details.src}" alt="{$shop.name|escape:'html':'UTF-8'}" width="{$shop.logo_details.width}" height="{$shop.logo_details.height}">
          {if $hdMark}
            <img class="hd-logo-m" src="{$hdMark|escape:'html':'UTF-8'}" alt="{$shop.name|escape:'html':'UTF-8'}" width="{$m4p_logo_mark_size.width|default:40|intval}" height="{$m4p_logo_mark_size.height|default:34|intval}">
          {/if}
        </a>

        {if $hd.compact}
          <button class="hd-catbtn" type="button" data-m4p-cats-toggle aria-controls="m4p-cats" aria-expanded="false">
            {include file='_partials/icon.tpl' icon='layout-grid' icon_size=18}
            {l s='Categories' d='Shop.Theme.Catalog'}
          </button>
        {/if}

        <div class="hd-srch" id="m4p-srch">
          {if Module::isEnabled('m4p_searchsuggest')}
            {widget name='m4p_searchsuggest'}
          {else}
            {widget name='ps_searchbar'}
          {/if}
        </div>

        <div class="hd-tools{if $hdLogged} hd-tools--user{/if}">
          {if $hdFold}
            <button class="hd-tool hd-srch-t" type="button" aria-controls="m4p-srch" aria-label="{l s='Search' d='Shop.Theme.Actions'}" title="{l s='Search' d='Shop.Theme.Actions'}">
              {include file='_partials/icon.tpl' icon='search' icon_size=22}
            </button>
          {/if}
          {if $hdLogged}
            {if !$configuration.is_catalog}
              {widget_block name='m4p_addtocartfromfile'}
                {if !empty($m4p_quick_order)}
                  <a class="hd-tool hd-tool--desk" href="{$m4p_quick_order.url|escape:'html':'UTF-8'}" aria-label="{$m4p_quick_order.label|escape:'html':'UTF-8'}" title="{$m4p_quick_order.label|escape:'html':'UTF-8'}">
                    {include file='_partials/icon.tpl' icon='zap' icon_size=22}
                    <span class="hd-lbl">{$m4p_quick_order.label|escape:'html':'UTF-8'}</span>
                  </a>
                {/if}
              {/widget_block}
              <a class="hd-tool hd-tool--desk" href="{$urls.pages.history}" aria-label="{l s='Orders' d='Shop.Theme.Customeraccount'}" title="{l s='Orders' d='Shop.Theme.Customeraccount'}">
                {include file='_partials/icon.tpl' icon='rotate-ccw' icon_size=22}
                <span class="hd-lbl">{l s='Orders' d='Shop.Theme.Customeraccount'}</span>
              </a>
            {/if}
            {if $hd.wishlist_url}
              <a class="hd-tool hd-tool--desk" href="{$hd.wishlist_url|escape:'html':'UTF-8'}" aria-label="{l s='Favourites' d='Shop.Theme.Global'}" title="{l s='Favourites' d='Shop.Theme.Global'}">
                {include file='_partials/icon.tpl' icon='heart' icon_size=22}
                <span class="hd-lbl">{l s='Favourites' d='Shop.Theme.Global'}</span>
              </a>
            {/if}
            <div class="hd-pop">
              <button class="hd-tool hd-tool--acc" type="button" aria-expanded="false" aria-controls="m4p-accp" aria-haspopup="dialog" aria-label="{l s='Account: %name%' sprintf=['%name%' => $hd.account.company] d='Shop.Theme.Customeraccount'}" title="{l s='Account: %name%' sprintf=['%name%' => $hd.account.company] d='Shop.Theme.Customeraccount'}">
                {include file='_partials/icon.tpl' icon='circle-user' icon_size=22}
                <span class="hd-lbl"><span class="hd-lbl-full">{$hd.account.company|escape:'html':'UTF-8'}</span><span class="hd-lbl-short">{l s='Account' d='Shop.Theme.Customeraccount'}</span><small>{if $m4p_shop.b2c|default:false}{l s='Your account' d='Shop.Theme.Customeraccount'}{else}{l s='Company account' d='Shop.Theme.Global'}{/if}</small></span>
                <span class="hd-cv">{include file='_partials/icon.tpl' icon='chevron-down' icon_size=18}</span>
              </button>
              <div class="hd-pp hd-acc" id="m4p-accp" role="dialog" aria-label="{if $m4p_shop.b2c|default:false}{l s='Your account' d='Shop.Theme.Customeraccount'}{else}{l s='Company account' d='Shop.Theme.Global'}{/if}" hidden>
                <button class="hd-pp-x" type="button" aria-label="{l s='Close' d='Shop.Theme.Global'}" title="{l s='Close' d='Shop.Theme.Global'}">
                  {include file='_partials/icon.tpl' icon='x' icon_size=18}
                </button>
                <div class="hd-acc-h">
                  <b>{$hd.account.company|escape:'html':'UTF-8'}</b>
                  {if $hd.account.nip || $hd.account.company != $hd.account.name}
                    <small>
                      {if $hd.account.nip}{l s='Tax ID %nip%' sprintf=['%nip%' => $hd.account.nip|escape:'html':'UTF-8'] d='Shop.Theme.Global'}{/if}
                      {if $hd.account.nip && $hd.account.company != $hd.account.name} | {/if}
                      {if $hd.account.company != $hd.account.name}{l s='logged in: %name%' sprintf=['%name%' => $hd.account.name|escape:'html':'UTF-8'] d='Shop.Theme.Global'}{/if}
                    </small>
                  {/if}
                </div>
                <div class="hd-acc-b" data-scroll-panel>
                <ul class="hd-acc-l">
                  <li><a href="{$urls.pages.my_account}">{include file='_partials/icon.tpl' icon='layout-grid' icon_size=18}{l s='Customer panel' d='Shop.Theme.Global'}</a></li>
                  {* Orders and shopping lists have their own icons in the desktop header; the menu keeps them on phones *}
                  {if !$configuration.is_catalog}
                    <li class="hd-acc-dup"><a href="{$urls.pages.history}">{include file='_partials/icon.tpl' icon='rotate-ccw' icon_size=18}{l s='Orders' d='Shop.Theme.Customeraccount'}</a></li>
                  {/if}
                  {if $hd.wishlist_url}
                    <li class="hd-acc-dup"><a href="{$hd.wishlist_url|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='heart' icon_size=18}{l s='Shopping lists' d='Shop.Theme.Global'}</a></li>
                  {/if}
                  <li><a href="{$urls.pages.addresses}">{include file='_partials/icon.tpl' icon='map-pin' icon_size=18}{l s='Delivery addresses' d='Shop.Theme.Global'}</a></li>
                  <li><a href="{$urls.pages.identity}">{include file='_partials/icon.tpl' icon='user' icon_size=18}{if $m4p_shop.b2c|default:false}{l s='Personal details' d='Shop.Theme.Global'}{else}{l s='Company details and users' d='Shop.Theme.Global'}{/if}</a></li>
                  {if !$configuration.is_catalog}
                    <li><a href="{$urls.pages.order_slip}">{include file='_partials/icon.tpl' icon='receipt' icon_size=18}{l s='Credit notes' d='Shop.Theme.Global'}</a></li>
                  {/if}
                  {if $configuration.voucher_enabled && !$configuration.is_catalog}
                    <li><a href="{$urls.pages.discount}">{include file='_partials/icon.tpl' icon='tag' icon_size=18}{l s='Discounts' d='Shop.Theme.Global'}</a></li>
                  {/if}
                  {if $configuration.return_enabled && !$configuration.is_catalog}
                    <li><a href="{$urls.pages.order_follow}">{include file='_partials/icon.tpl' icon='package' icon_size=18}{l s='Returns' d='Shop.Theme.Global'}</a></li>
                  {/if}
                </ul>
                {if $hd.account.manager}
                  <div class="hd-rep">
                    <small>{l s='Account manager' d='Shop.Theme.Global'}</small>
                    <b>{$hd.account.manager.name|escape:'html':'UTF-8'}</b>
                    {if $hd.hours}<small>{$hd.hours|escape:'html':'UTF-8'}</small>{/if}
                    {* without a number of their own the manager is reached through the sales department *}
                    {$repPhone = $hd.account.manager.phone|default:$hd.phone}
                    {$repPhoneHref = ($hd.account.manager.phone) ? $hd.account.manager.phone_href : $hd.phone_href}
                    <div class="hd-rep-a" data-cta-placement="account_manager" data-cta-kind="link" data-cta-trigger="static">
                      {if $repPhone}
                        <a class="btn btn-outline-primary" data-cta-channel="phone" href="tel:{$repPhoneHref|escape:'html':'UTF-8'}" title="{$repPhone|escape:'html':'UTF-8'}">
                          {include file='_partials/icon.tpl' icon='phone' icon_size=16}{l s='Call' d='Shop.Theme.Global'}
                        </a>
                      {/if}
                      <a class="btn btn-outline-primary" data-cta-channel="email" href="mailto:{$hd.account.manager.email|escape:'html':'UTF-8'}" title="{$hd.account.manager.email|escape:'html':'UTF-8'}">
                        {include file='_partials/icon.tpl' icon='mail' icon_size=16}{l s='Write an e-mail' d='Shop.Theme.Global'}
                      </a>
                    </div>
                  </div>
                {/if}
                </div>
                <a class="hd-acc-o" href="{$urls.actions.logout}" rel="nofollow">{include file='_partials/icon.tpl' icon='log-out' icon_size=18}{l s='Sign out' d='Shop.Theme.Actions'}</a>
              </div>
            </div>
          {else}
            <a class="hd-tool" href="{$urls.pages.authentication}?back={$urls.current_url|urlencode}" rel="nofollow" aria-label="{l s='Sign in' d='Shop.Theme.Actions'}">
              {include file='_partials/icon.tpl' icon='user' icon_size=22}
              <span class="hd-lbl">{l s='Sign in' d='Shop.Theme.Actions'}</span>
            </a>
            {if $hd.wishlist_url}
              <a class="hd-tool hd-tool--desk" href="{$urls.pages.authentication}?back={$hd.wishlist_url|urlencode}" rel="nofollow" aria-label="{l s='Favourites' d='Shop.Theme.Global'}">
                {include file='_partials/icon.tpl' icon='heart' icon_size=22}
                <span class="hd-lbl">{l s='Favourites' d='Shop.Theme.Global'}</span>
              </a>
            {/if}
          {/if}

          {if !$configuration.is_catalog}
            {widget name='ps_shoppingcart'}
          {/if}
        </div>
      </div>
    </div>

    <div class="hd-cats" id="m4p-cats">{widget name='m4p_megamenu'}</div>

    <div class="hd-dwscrim" hidden></div>
    <div class="dw" id="m4p-dw" role="dialog" aria-modal="true" aria-label="{l s='Menu' d='Shop.Theme.Global'}" hidden>
      <div class="dw-in">
        <div class="dw-lv" data-lv="root">
          {if $hdLogged}
            <div class="dw-co">
              <span>{include file='_partials/icon.tpl' icon='circle-user' icon_size=22}</span>
              <b>{$hd.account.company|escape:'html':'UTF-8'}</b>
              <small>{if $m4p_shop.b2c|default:false}{l s='Your account' d='Shop.Theme.Customeraccount'}{else}{l s='Company account' d='Shop.Theme.Global'}{/if}</small>
            </div>
            <ul class="dw-tools">
              {if !$configuration.is_catalog}
                {widget_block name='m4p_addtocartfromfile'}
                  {if !empty($m4p_quick_order)}
                    <li><a href="{$m4p_quick_order.url|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='zap' icon_size=18}{$m4p_quick_order.label|escape:'html':'UTF-8'}</a></li>
                  {/if}
                {/widget_block}
                <li><a href="{$urls.pages.history}">{include file='_partials/icon.tpl' icon='rotate-ccw' icon_size=18}{l s='Orders' d='Shop.Theme.Customeraccount'}</a></li>
              {/if}
              {if $hd.wishlist_url}
                <li><a href="{$hd.wishlist_url|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='heart' icon_size=18}{l s='Shopping lists' d='Shop.Theme.Global'}</a></li>
              {/if}
            </ul>
          {else}
            <div class="dw-acc">
              <a class="hd-btn" href="{$urls.pages.authentication}?back={$urls.current_url|urlencode}" rel="nofollow">{l s='Sign in' d='Shop.Theme.Actions'}</a>
              <a class="hd-btn hd-btn--ghost" href="{$hd.registration_url|escape:'html':'UTF-8'}">{l s='Become a customer' d='Shop.Theme.Global'}</a>
            </div>
          {/if}

          {widget name='m4p_megamenu' m4p_variant='drawer'}

          {if $hd.phone || $hd.hours}
            <div class="dw-ct" data-cta-placement="header" data-cta-kind="link" data-cta-trigger="static">
              <b>{l s='Sales department' d='Shop.Theme.Global'}</b>
              {if $hd.phone}
                <a data-cta-channel="phone" href="tel:{$hd.phone_href|escape:'html':'UTF-8'}">{include file='_partials/icon.tpl' icon='phone' icon_size=18}{$hd.phone|escape:'html':'UTF-8'}</a>
              {/if}
              {if $hd.hours}<small>{$hd.hours|escape:'html':'UTF-8'}</small>{/if}
            </div>
          {/if}
        </div>
        {widget name='m4p_megamenu' m4p_variant='drawer-levels'}
      </div>
    </div>
  </div>
{/block}
