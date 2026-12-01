{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
<section class="footer-col" aria-labelledby="footer_contactinfo_title">

  <p id="footer_contactinfo_title" class="footer-col__title">
    {l s='Store information' d='Shop.Theme.Global'}
    <button
      class="d-md-none"
      type="button"
      data-bs-toggle="collapse"
      data-bs-target="#footer_contactinfo"
      aria-expanded="false"
      aria-controls="footer_contactinfo"
    >
      <span class="visually-hidden">{l s='Open shop information' d='Shop.Theme.Global'}</span>
      {include file='_partials/icon.tpl' icon='chevron-down' icon_size=30}
    </button>
  </p>

  <div class="footer-col__content collapse" id="footer_contactinfo">

    <p class="footer-shop-name">
      <span class="footer-shop-name__shop">{l s='Sklep' d='Shop.Theme.Global'}</span>
      <span class="footer-shop-name__b2b">{l s='B2B' d='Shop.Theme.Global'}</span>
    </p>
    <p class="footer-store-desc">{l s='Opis sklepu' d='Shop.Theme.Global'}</p>

    {if $contact_infos.address.formatted}
      <div class="footer-contact-row">
        {include file='_partials/icon.tpl' icon='map-pin' icon_size=17}
        <address class="footer-contact-address">{$contact_infos.address.formatted nofilter}</address>
      </div>
    {/if}

    {if $contact_infos.phone}
      <div class="footer-contact-row">
        {include file='_partials/icon.tpl' icon='phone' icon_size=18}
        <a href="tel:{$contact_infos.phone}"
           aria-label="{l s='Call us at: %phone%' sprintf=['%phone%' => $contact_infos.phone] d='Shop.Theme.Global'}">
          {$contact_infos.phone}
        </a>
      </div>
    {/if}

    {if $contact_infos.fax}
      <div class="footer-contact-row">
        {include file='_partials/icon.tpl' icon='printer' icon_size=18}
        <a href="tel:{$contact_infos.fax}"
           aria-label="{l s='Send us a fax to: %fax%' sprintf=['%fax%' => $contact_infos.fax] d='Shop.Theme.Global'}">
          {$contact_infos.fax}
        </a>
      </div>
    {/if}

    {if $contact_infos.email && $display_email}
      <div class="footer-contact-row">
        {include file='_partials/icon.tpl' icon='mail' icon_size=17}
        <a href="mailto:{$contact_infos.email}"
           aria-label="{l s='Send us an email to: %email%' sprintf=['%email%' => $contact_infos.email] d='Shop.Theme.Global'}">
          {$contact_infos.email}
        </a>
      </div>
    {/if}

    {* rendered here instead of displayFooterBefore — see footer.tpl and .footer-social-* in footer.css *}
    {hook h='displayFooterBefore' mod='ps_socialfollow'}

  </div>
</section>
