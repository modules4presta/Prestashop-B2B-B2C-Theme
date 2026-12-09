{**
 * Order lines of the m4p mail theme (order_conf). Rendered at send time without the CSS inliner, so styles stay inline.
 * Serves every language: MailPartialTemplateRenderer falls back to themes/<theme>/mails/en/.
 * image_url comes from m4p_core; without it the line has no image.
 *}
{foreach $list as $product}
<tr>
  <td class="ol-ln" style="padding:14px 0;{if !$product@first}border-top:1px solid #e6e6e0;{/if}vertical-align:top;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;color:#1c1c1a;">
    <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
      <tr>
        {if !empty($product['image_url'])}
        <td class="ol-img" width="72" style="width:72px;vertical-align:top;"><img src="{$product['image_url']|escape:'html':'UTF-8'}" width="56" height="56" alt="" style="display:block;width:56px;height:56px;border:0;border-radius:4px;background-color:#f8f8f5;"></td>
        {/if}
        <td style="vertical-align:top;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;color:#1c1c1a;">
          <p class="ol-tx" style="margin:0;font-weight:600;color:#1c1c1a;">{$product['name']|escape:'html':'UTF-8'}</p>
          {if $product['reference']}
          <p class="ol-tx2" style="margin:0;font-size:12.5px;color:#5f5b52;">{l s='Reference' d='Emails.Body'} {$product['reference']|escape:'html':'UTF-8'}</p>
          {/if}
          <p class="ol-tx" style="margin:4px 0 0;font-size:13.5px;color:#1c1c1a;">{$product['quantity']|escape:'html':'UTF-8'}{if $product['unit_price']} × {$product['unit_price']|escape:'html':'UTF-8'}{/if}</p>
          {hook h='displayProductPriceBlock' product=$product type="unit_price"}
          {foreach $product['customization'] as $customization}
          <p class="ol-tx2" style="margin:4px 0 0;font-size:12.5px;color:#5f5b52;">{$customization['customization_text'] nofilter}{if count($product['customization']) > 1} × {$customization['customization_quantity']|escape:'html':'UTF-8'}{/if}</p>
          {/foreach}
          <div class="ol-tm" style="display:none;max-height:0;overflow:hidden;mso-hide:all;">
            <p class="ol-tx" style="margin:6px 0 0;font-weight:600;color:#1c1c1a;white-space:nowrap;">{$product['price']|escape:'html':'UTF-8'}</p>
          </div>
        </td>
      </tr>
    </table>
  </td>
  <td class="ol-c-tot ol-ln ol-tx" align="right" width="112" style="width:112px;padding:14px 0 14px 12px;{if !$product@first}border-top:1px solid #e6e6e0;{/if}vertical-align:top;text-align:right;white-space:nowrap;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;font-weight:600;color:#1c1c1a;">{$product['price']|escape:'html':'UTF-8'}</td>
</tr>
{/foreach}
