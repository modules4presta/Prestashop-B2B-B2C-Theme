{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * "Nothing here" card of the no-results and 404 pages: icon, title, one sentence, the search field and an
 * optional link home; under it the most ordered products from m4p_core.
 *
 * @param string $nf_icon sprite slug
 * @param string $nf_title the page H1
 * @param string $nf_text
 * @param string $nf_query search phrase to prefill
 * @param bool $nf_home show the link to the home page
 *}
<section class="not-found">
  <div class="not-found__card">
    {include file='_partials/icon.tpl' icon=$nf_icon icon_size=28 icon_class='not-found__icon'}
    <h1 class="not-found__title">{$nf_title}</h1>
    <p class="not-found__text">{$nf_text}</p>
    <form class="not-found__search" action="{$urls.pages.search}" method="get" role="search">
      <label class="not-found__field">
        {include file='_partials/icon.tpl' icon='search' icon_size=16}
        <input type="search" name="s" value="{$nf_query|default:''|escape:'html':'UTF-8'}" placeholder="{l s='Name, reference or EAN' d='Shop.Theme.Catalog'}" aria-label="{l s='Name, reference or EAN' d='Shop.Theme.Catalog'}">
      </label>
      <button class="btn btn-primary" type="submit">{l s='Search' d='Shop.Theme.Actions'}</button>
    </form>
    {if !empty($nf_home)}
      <a class="not-found__home" href="{$urls.pages.index}">{include file='_partials/icon.tpl' icon='house' icon_size=16}{l s='Home page' d='Shop.Theme.Global'}</a>
    {/if}
  </div>

  {if !empty($m4p_bestsellers)}
    <section class="not-found__products" aria-labelledby="not-found-products">
      <h2 class="not-found__products-title" id="not-found-products">{l s='Most ordered' d='Shop.Theme.Catalog'}</h2>
      <div class="products not-found__grid">
        {foreach from=$m4p_bestsellers item='product' key='position'}
          {include file='catalog/_partials/miniatures/product.tpl' product=$product position=$position}
        {/foreach}
      </div>
    </section>
  {/if}
</section>
