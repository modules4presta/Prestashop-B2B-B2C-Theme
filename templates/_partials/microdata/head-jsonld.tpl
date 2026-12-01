{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$jsonFlags = 320}{* JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE *}
{$organization = ['@context' => 'https://schema.org', '@type' => 'Organization', '@id' => "{$urls.pages.index}#organization", 'name' => $shop.name, 'url' => $urls.pages.index]}
{if $shop.logo_details}
  {$organization.logo = ['@type' => 'ImageObject', 'url' => $shop.logo_details.src]}
{/if}
{* Identity and policies from m4p_jsonld (name, url, sameAs of the organization behind the shop) *}
{if isset($modules.m4p_jsonld.organization)}
  {foreach $modules.m4p_jsonld.organization as $property => $value}
    {$organization.$property = $value}
  {/foreach}
{/if}
{$publisher = ['@id' => $organization['@id']]}
<script type="application/ld+json">{$organization|json_encode:$jsonFlags nofilter}</script>

<script type="application/ld+json">{['@context' => 'https://schema.org', '@type' => 'WebPage', 'isPartOf' => ['@type' => 'WebSite', 'url' => $urls.pages.index, 'name' => $shop.name, 'publisher' => $publisher], 'name' => $page.meta.title, 'url' => $urls.current_url]|json_encode:$jsonFlags nofilter}</script>

{if $page.page_name == 'index'}
  {* No SearchAction: Google retired the sitelinks search box in 2024. *}
  {$website = ['@context' => 'https://schema.org', '@type' => 'WebSite', 'url' => $urls.pages.index, 'name' => $shop.name, 'publisher' => $publisher]}
  {if $shop.logo_details}
    {$website.image = ['@type' => 'ImageObject', 'url' => $shop.logo_details.src]}
  {/if}
  <script type="application/ld+json">{$website|json_encode:$jsonFlags nofilter}</script>
{/if}

{if isset($breadcrumb.links[1])}
  <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "BreadcrumbList",
      "itemListElement": [
        {foreach from=$breadcrumb.links item=path name=breadcrumb}
          {
            "@type": "ListItem",
            "position": {$smarty.foreach.breadcrumb.iteration},
            "name": "{$path.title}",
            "item": "{$path.url}"
            }{if !$smarty.foreach.breadcrumb.last},{/if}
          {/foreach}]
        }
  </script>
{/if}
