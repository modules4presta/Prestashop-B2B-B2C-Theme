{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Account menu row of the API key (dropshipping customers only).
 *}

{include file='components/account-menu-link.tpl' acc_href=$dropship_api_link acc_icon='key' acc_label={l s='API key' d='Shop.Theme.Customeraccount'} acc_current=($page.page_name == 'module-m4p_dropshipping_gateway-apiaccount')}
