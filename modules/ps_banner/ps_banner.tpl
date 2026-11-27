{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

{if isset($banner_img)}
  <section class="ps-banner">
    <div class="ps-banner-wrap">
      <a class="ps-banner-inner" href="{$banner_link|escape:'html':'UTF-8'}" title="{$banner_title|escape:'html':'UTF-8'}" aria-label="{$banner_title|escape:'html':'UTF-8'}"
         {if isset($banner_use_image) && $banner_use_image && isset($banner_img) && $banner_img != ''}style="background: url('{$banner_img}') no-repeat center center; background-size: cover;"{/if}>
        
        {if !isset($banner_use_image) || !$banner_use_image}
        <div class="ps-banner-blob-1"></div>
        <div class="ps-banner-blob-2"></div>
        <div class="ps-banner-body">
          <div class="ps-banner-title">
            {if !empty($banner_title_bold)}<strong>{$banner_title_bold|escape:'html':'UTF-8'}</strong>{/if}
            {if !empty($banner_title)}{$banner_title|escape:'html':'UTF-8'}{/if}
          </div>
          {if !empty($banner_desc)}
          <div class="ps-banner-desc">
            {$banner_desc|escape:'html':'UTF-8'}
          </div>
          {/if}
          <div class="ps-banner-cta">
            {if !empty($banner_cta)}{$banner_cta|escape:'html':'UTF-8'}{else}{l s='See more' d='Shop.Theme.Actions'}{/if} 
            {include file='_partials/icon.tpl' icon='arrow-right' icon_size=14}
          </div>
        </div>
        {else}
        {* If 'Use image only' is selected, add an empty container to keep clickability and any height *}
        <div class="ps-banner-body ps-banner-body--empty"></div>
        {/if}

      </a>
    </div>
  </section>
{/if}
