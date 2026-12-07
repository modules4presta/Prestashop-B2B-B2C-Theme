{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Customer account shell (layout/account.css): breadcrumbs, the account menu with the account manager card in a
 * sticky 260 px column, the page beside it. Guest order tracking has no menu.
 *}

{extends file=$layout}

{block name='content'}
  {$accMenu = $customer.is_logged && !$customer.is_guest}
  {if $accMenu}{assign var='m4p_account_page' value=true scope='global'}{/if}
  {$accPage = $page.page_name}
  {$accNip = $m4p_header.account.nip|default:$customer.siret|default:''|trim}
  {$accCompany = $accMenu && (($customer.company|default:''|trim) != '' || $accNip != '')}
  {* The manager card (the messages head on their page) gives the same phone and e-mail as the sales department:
     the strip and the footer leave them out on these pages. *}
  {$accMgr = $m4p_header.account.manager|default:null}
  {$accSales = $m4p_footer|default:[]}
  {$accMgrShown = $accMgr && ($accCompany || $accPage == 'module-m4p_customermanager-message')}
  {$accSamePhone = empty($accSales.phone_href) || ($accMgr.phone_href|default:'') == $accSales.phone_href}
  {$accSameEmail = empty($accSales.email) || ($accMgr.email|default:'') == $accSales.email}
  {if $accMgrShown && $accSamePhone && $accSameEmail}{assign var='m4p_sales_contact_shown' value=true scope='global'}{/if}
  {if $accPage == 'my-account'}{capture name='accTitle'}{l s='Dashboard' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif in_array($accPage, ['history', 'order-detail'])}{capture name='accTitle'}{l s='Orders' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'module-blockwishlist-lists'}{capture name='accTitle'}{l s='Shopping lists' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'module-ps_emailalerts-account'}{capture name='accTitle'}{l s='Stock alerts' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'discount'}{capture name='accTitle'}{l s='Discount codes' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'order-slip'}{capture name='accTitle'}{l s='Invoice corrections' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif in_array($accPage, ['address', 'addresses'])}{capture name='accTitle'}{l s='Addresses' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'module-m4p_dropshipping_gateway-apiaccount'}{capture name='accTitle'}{l s='API key' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'module-m4p_customermanager-message'}{capture name='accTitle'}{l s='Messages with your account manager' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'module-psgdpr-gdpr'}{capture name='accTitle'}{l s='My data' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'identity' && $accCompany}{capture name='accTitle'}{l s='Company details and login' d='Shop.Theme.Customeraccount'}{/capture}
  {elseif $accPage == 'identity'}{capture name='accTitle'}{l s='Personal details and login' d='Shop.Theme.Customeraccount'}{/capture}
  {else}{capture name='accTitle'}{$page.meta.title|default:''}{/capture}
  {/if}
  {$accTitle = $smarty.capture.accTitle|trim}

  {if $accMenu}
    <nav class="breadcrumb__wrapper m4p-acc__crumbs" aria-label="{l s='Breadcrumb' d='Shop.Theme.Customeraccount'}">
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a class="breadcrumb-link" href="{$urls.pages.index}"><span>{l s='Home page' d='Shop.Theme.Customeraccount'}</span></a></li>
        {if $accPage == 'my-account'}
          <li class="breadcrumb-item"><span aria-current="page">{l s='My account' d='Shop.Theme.Customeraccount'}</span></li>
        {else}
          <li class="breadcrumb-item"><a class="breadcrumb-link" href="{$urls.pages.my_account}"><span>{l s='My account' d='Shop.Theme.Customeraccount'}</span></a></li>
          {if $accPage == 'order-detail' && !empty($order.details.reference)}
            <li class="breadcrumb-item"><a class="breadcrumb-link" href="{$urls.pages.history}"><span>{$accTitle}</span></a></li>
            <li class="breadcrumb-item"><span aria-current="page">{l s='Order %reference%' sprintf=['%reference%' => $order.details.reference] d='Shop.Theme.Customeraccount'}</span></li>
          {elseif $accTitle}
            <li class="breadcrumb-item"><span aria-current="page">{$accTitle}</span></li>
          {/if}
        {/if}
      </ol>
    </nav>
  {/if}

  <div class="m4p-acc{if !$accMenu} m4p-acc--plain{/if}"{if !empty($m4p_sales_contact_shown)} data-m4p-sales-contact{/if}>
    {if $accMenu}
      {include file='components/account-menu.tpl' acc_title=$accTitle acc_page=$accPage acc_company=$accCompany acc_nip=$accNip}
    {/if}

    <div class="m4p-acc__main">
      {block name='page_header_container'}
        {block name='page_title'}
          <div class="page-header">
            {include file='components/page-title-section.tpl' title={$smarty.block.child}}
          </div>
        {/block}

        {block name='account_link'}{/block}
      {/block}

      {block name='page_content_container'}
        <section id="content" class="page-content page-content--customer">
          {block name='page_content_top'}{/block}

          {block name='page_content'}{/block}
        </section>
      {/block}

      {block name='page_footer_container'}
        {block name='page_footer'}
          {block name='my_account_links'}{/block}
        {/block}
      {/block}
    </div>
  </div>
{/block}
