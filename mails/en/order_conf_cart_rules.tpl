{**
 * Discount rows of the totals table in the m4p mail theme (order_conf); styles stay inline.
 *}
{foreach $list as $cart_rule}
<tr>
  <td class="tt-k" style="padding:6px 0;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;color:#5f5b52;">{$cart_rule['voucher_name']|escape:'html':'UTF-8'}</td>
  <td class="tt-n" align="right" style="padding:6px 0;text-align:right;white-space:nowrap;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.5;color:#1c1c1a;">{$cart_rule['voucher_reduction']|escape:'html':'UTF-8'}</td>
</tr>
{/foreach}
