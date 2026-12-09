{**
 * Tax row of the order totals, rendered by m4p_core: added to the subtotal, or under the total that includes it.
 *}
{if $list.included}
<tr>
  <td class="tt-k" style="padding:4px 0 0;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:13px;line-height:1.5;color:#5f5b52;">{$list.label|escape:'html':'UTF-8'}</td>
  <td class="tt-k" align="right" style="padding:4px 0 0;text-align:right;white-space:nowrap;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:13px;line-height:1.5;color:#5f5b52;">{$list.value|escape:'html':'UTF-8'}</td>
</tr>
{else}
<tr>
  <td class="tt-k" style="padding:6px 0;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;color:#5f5b52;">{$list.label|escape:'html':'UTF-8'}</td>
  <td class="tt-n" align="right" style="padding:6px 0;text-align:right;white-space:nowrap;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;color:#1c1c1a;">{$list.value|escape:'html':'UTF-8'}</td>
</tr>
{/if}
