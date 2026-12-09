{**
 * Carrier, tracking number and destination of the shipping mails, rendered by m4p_core; same look as the label – value list.
 *}
<table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
  <tr>
    <td style="padding-top:24px;">
      <table class="kv" role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#f8f8f5" style="border-collapse:collapse;background-color:#f8f8f5;border-radius:6px;">
        {foreach $list.rows as $row}
        <tr>
          <td class="kv-k stk{if $row@last} kv-last{/if}" width="40%" style="width:40%;padding:12px 16px;vertical-align:top;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;color:#5f5b52;{if !$row@last}border-bottom:1px solid #e6e6e0;{/if}">{$row.label|escape:'html':'UTF-8'}</td>
          <td class="kv-v stk{if $row@last} kv-last{/if}" style="padding:12px 16px;vertical-align:top;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;font-weight:600;color:#1c1c1a;{if !$row@last}border-bottom:1px solid #e6e6e0;{/if}">{if isset($row.lines)}{foreach $row.lines as $line}{$line|escape:'html':'UTF-8'}{if !$line@last}<br>{/if}{/foreach}{else}{$row.value|escape:'html':'UTF-8'}{/if}</td>
        </tr>
        {/foreach}
      </table>
      {if $list.link}
      <p style="margin:0;padding-top:4px;"><a class="lk" href="{$list.link|escape:'html':'UTF-8'}" target="_blank" style="display:inline-block;padding:12px 0;line-height:20px;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;color:#0f5257;font-weight:600;text-decoration:underline;">{$list.link_label|escape:'html':'UTF-8'}</a></p>
      {/if}
    </td>
  </tr>
</table>
