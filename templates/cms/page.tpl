{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

{extends file='page.tpl'}

{block name='page_title'}
  {$cms.meta_title}
{/block}

{block name='page_header_container'}{/block}

{block name='page_content_container'}
  {if !empty($cms_toc)}{$cmsUpdated = $cms.date_upd|default:''}{else}{$cmsUpdated = ''}{/if}
  {capture name='cms_after'}{hook h='displayCMSDisputeInformation'}{hook h='displayCMSPrintButton'}{/capture}
  {include file='cms/_partials/document.tpl'
    title=$cms.meta_title
    content=$cms.content
    toc=$cms_toc|default:[]
    crumbs=$breadcrumb.links
    updated=$cmsUpdated
    after=$smarty.capture.cms_after|trim
    email=$m4p_footer.email|default:''
  }
{/block}
