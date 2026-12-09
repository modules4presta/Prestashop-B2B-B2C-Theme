{**
 * Address and contact links of the mail footer, rendered by m4p_core.
 *}
{if $list.address}
<p class="ft-a" style="margin:0;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:13px;line-height:1.5;color:#5f5b52;">{$list.address|escape:'html':'UTF-8'}</p>
{/if}
<p style="margin:0;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;font-size:13px;line-height:1.5;color:#5f5b52;">{foreach $list.links as $link}{if $link@first}<a class="lk" href="{$link.href|escape:'html':'UTF-8'}" style="display:inline-block;padding:4px 0;line-height:20px;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;color:#0f5257;font-weight:600;text-decoration:underline;">{$link.label|escape:'html':'UTF-8'}</a>{else}{if $link@index == 1}<span class="ft-sep ft-sep-break" style="padding:0 8px;color:#5f5b52;" aria-hidden="true">|</span><span class="ft-rest" style="white-space:nowrap;">{else}<span class="ft-sep" style="padding:0 8px;color:#5f5b52;" aria-hidden="true">|</span>{/if}<a class="lk" href="{$link.href|escape:'html':'UTF-8'}" style="display:inline-block;padding:4px 0;line-height:20px;font-family:Onest,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;color:#0f5257;font-weight:600;text-decoration:underline;">{$link.label|escape:'html':'UTF-8'}</a>{/if}{if $link@last && $link@index > 0}</span>{/if}{/foreach}</p>
