{**
 * A labelled message panel, rendered by m4p_core only when the message is not empty.
 *}
<table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
  <tr>
    <td style="padding-top:24px;">
      <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;"><tr><td class="apn" bgcolor="#f8f8f5" style="padding:16px;background-color:#f8f8f5;border-radius:6px;vertical-align:top;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;">
        <p class="al" style="margin:0;font-size:12.5px;font-weight:500;line-height:1.5;color:#5f5b52;">{$list.label|escape:'html':'UTF-8'}</p>
        <div class="ad" style="padding-top:4px;font-size:14px;line-height:1.5;color:#1c1c1a;">{$list.html nofilter}</div>
      </td></tr></table>
    </td>
  </tr>
</table>
