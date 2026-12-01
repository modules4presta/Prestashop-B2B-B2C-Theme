{**
 * Category questions as an accordion under the category text (FAQPage markup kept from the module).
 *}
{assign var=faqSchema value=$m4pFaqStructuredData}
<section class="m4p-category-faq" aria-labelledby="m4p-category-faq-title"{if $faqSchema} itemscope itemtype="https://schema.org/FAQPage"{/if}>
  <h2 id="m4p-category-faq-title" class="m4p-category-faq__title">{l s='Frequently asked questions' d='Shop.Theme.Catalog'}</h2>
  <div class="m4p-category-faq__list">
    {foreach from=$m4pFaqItems item=faq}
      <details class="m4p-category-faq__item m4p-disclosure"{if $faqSchema} itemscope itemprop="mainEntity" itemtype="https://schema.org/Question"{/if}>
        <summary class="m4p-category-faq__question"><span{if $faqSchema} itemprop="name"{/if}>{$faq.question}</span>{include file='_partials/icon.tpl' icon='chevron-down' icon_size=20 icon_class='m4p-disclosure__chev'}</summary>
        <div class="m4p-category-faq__answer"{if $faqSchema} itemscope itemprop="acceptedAnswer" itemtype="https://schema.org/Answer"{/if}>
          <div{if $faqSchema} itemprop="text"{/if}>{$faq.answer nofilter}</div>
        </div>
      </details>
    {/foreach}
  </div>
</section>
