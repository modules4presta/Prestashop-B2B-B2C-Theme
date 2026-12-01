{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}

{if $homeslider.slides}
  <section class="ps-imageslider">
    <div
      id="ps_imageslider"
      class="carousel slide"
      {* no data-bs-ride: auto-rotation starting at load repaints new large
         images and drags the LCP timestamp to the last rotation; custom.js
         starts cycling on first user interaction instead *}
      {if $homeslider.speed > 0}data-cycle-on-interaction="true"{/if}
      {if $homeslider.pause !== "hover"}data-bs-pause="false"{/if}
      {if $homeslider.wrap === "false"}data-bs-wrap="false"{/if}
    >
      <div class="carousel-indicators">
        {foreach from=$homeslider.slides item=slide name='homeslider'}
          <button
            type="button"
            data-bs-target="#ps_imageslider"
            data-bs-slide-to="{$slide@index}"
            aria-label="{l s='Go to slide %slide_index%' sprintf=['%slide_index%'=> $slide@iteration] d='Shop.Theme.Global'}"
            class="{if $slide@first}active{/if}"
            {if $slide@first}aria-current="true"{/if}
          ></button>
        {/foreach}
      </div>

      <div class="carousel-inner" role="list" aria-label="{l s='Carousel container' d='Shop.Theme.Global'}">
        {foreach from=$homeslider.slides item=slide name='homeslider'}
          <div class="carousel-item{if $slide@first} active{/if}" role="listitem"{if $homeslider.speed > 0} data-bs-interval="{$homeslider.speed}"{/if}>

            <div class="slider-slide">

              {if !empty($slide.image_url)}<img class="slider-slide__bg" src="{$slide.image_url}" alt="{$slide.legend|escape:'html':'UTF-8'}" width="1920" height="600"{if $slide@first} fetchpriority="high" loading="eager"{else} fetchpriority="low" loading="lazy" decoding="async"{/if}>{/if}

              <div class="slider-slide__content">
                {if !empty($slide.legend)}<span class="slider-label">{$slide.legend|escape:'html':'UTF-8'}</span>{/if}
                {if $slide@first && $page.page_name === 'index'}
                  <h1 class="slider-card__title">{$slide.title|escape:'html':'UTF-8'}</h1>
                {else}
                  <p class="slider-card__title">{$slide.title|escape:'html':'UTF-8'}</p>
                {/if}
                <p class="slider-card__body">{$slide.description|strip_tags}</p>
                {assign var='hasCta' value=!empty($slide.url) && !empty($slide.button_text)}
                {* always reserve the CTA's slot so slide height doesn't jump when a slide has no button *}
                <a class="slider-cta{if !$hasCta} slider-cta--empty{/if}"{if $hasCta} href="{$slide.url}"{else} aria-hidden="true" tabindex="-1"{/if}>{if $hasCta}{$slide.button_text|escape:'html':'UTF-8'}{/if}</a>
              </div>

            </div>

          </div>
        {/foreach}
      </div>

      <button class="carousel-control-prev" type="button" data-bs-target="#ps_imageslider" data-bs-slide="prev" aria-label="{l s='Previous' d='Shop.Theme.Actions'}">
        {include file='_partials/icon.tpl' icon='chevron-left' icon_size=20}
        <span class="visually-hidden">{l s='Previous' d='Shop.Theme.Actions'}</span>
      </button>
      <button class="carousel-control-next" type="button" data-bs-target="#ps_imageslider" data-bs-slide="next" aria-label="{l s='Next' d='Shop.Theme.Actions'}">
        {include file='_partials/icon.tpl' icon='chevron-right' icon_size=20}
        <span class="visually-hidden">{l s='Next' d='Shop.Theme.Actions'}</span>
      </button>
    </div>
  </section>
{/if}
