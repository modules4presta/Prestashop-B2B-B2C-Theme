{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{extends file='page.tpl'}

{block name='breadcrumb'}{/block}

{block name='page_header_container'}{/block}

{block name='page_content_container'}
  {include file='components/not-found-card.tpl'
    nf_icon='circle-alert'
    nf_title={l s='This page does not exist' d='Shop.Theme.Catalog'}
    nf_text={l s='The address is out of date or has a typo. The product may have been withdrawn from the offer.' d='Shop.Theme.Catalog'}
    nf_home=true
  }
  {hook h='displayNotFound'}
{/block}
