{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Banner between the products (m4p_listingbanner) with the arrow from the theme sprite.
 *}
<aside class="m4p-lb" aria-label="{$m4p_lb.title|escape:'html':'UTF-8'}">
  <img class="m4p-lb__img" src="{$m4p_lb.image|escape:'html':'UTF-8'}" width="{$m4p_lb.width|intval}" height="{$m4p_lb.height|intval}" alt="" loading="lazy" decoding="async">
  <div class="m4p-lb__body">
    <p class="m4p-lb__title">{$m4p_lb.title|escape:'html':'UTF-8'}</p>
    {if $m4p_lb.text}
      <p class="m4p-lb__text">{$m4p_lb.text|escape:'html':'UTF-8'}</p>
    {/if}
    {if $m4p_lb.button && $m4p_lb.link}
      <a class="m4p-lb__btn" href="{$m4p_lb.link|escape:'html':'UTF-8'}">
        {$m4p_lb.button|escape:'html':'UTF-8'}
        {include file='_partials/icon.tpl' icon='arrow-right' icon_size=16}
      </a>
    {/if}
  </div>
</aside>
