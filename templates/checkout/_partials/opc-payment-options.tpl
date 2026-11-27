{* Payment options grid for the OPC step. Extracted into a partial so it can be
   re-rendered server-side after a carrier change (some payment methods are filtered
   per carrier — e.g. cash on delivery). The .js-opc-payment-options wrapper is the
   replaceWith target used by the carrier-change handler in one-page-checkout.tpl. *}
<div class="opc-options js-opc-payment-options">
    {foreach from=$payment_options item=module_options}
        {foreach from=$module_options item=option}
            <label for="{$option.id}" class="opc-option" id="{$option.id}-container">
                <input
                    class="opc-option-input ps-shown-by-js {if $option.binary} binary {/if}"
                    id="{$option.id}"
                    data-module-name="{$option.module_name}"
                    name="payment-option"
                    type="radio"
                    required
                >
                <span class="opc-option-check">{include file='_partials/icon.tpl' icon='check' icon_size=13}</span>
                {if !empty($m4p_methods.payments[$option.module_name])}
                    <span class="opc-option-icon">{include file='_partials/icon.tpl' icon=$m4p_methods.payments[$option.module_name] icon_size=20}</span>
                {elseif $option.logo}
                    <img class="opc-option-logo" src="{$option.logo}" alt="{$option.call_to_action_text}" loading="lazy">
                {/if}
                {$_pay = $m4p_methods.payment_texts[$option.module_name]|default:[]}
                <span class="opc-option-body">
                    <span class="opc-option-title">{if !empty($_pay.name)}{$_pay.name|escape:'html':'UTF-8'}{else}{$option.call_to_action_text}{/if}</span>
                    {if !empty($_pay.note)}<span class="opc-option-meta">{$_pay.note|escape:'html':'UTF-8'}</span>{/if}
                </span>
            </label>

            {if $option.additionalInformation}
                <div id="{$option.id}-additional-information" class="opc-option-extra js-additional-information additional-information ps-hidden">
                    {$option.additionalInformation nofilter}
                </div>
            {/if}

            <div id="pay-with-{$option.id}-form" class="js-payment-option-form ps-hidden">
                {if $option.form}
                    {$option.form nofilter}
                {else}
                    <form id="payment-{$option.id}-form" method="POST" action="{$option.action nofilter}">
                        {foreach from=$option.inputs item=input}
                            <input type="{$input.type}" name="{$input.name}" value="{$input.value}">
                        {/foreach}
                        <button style="display:none" id="pay-with-{$option.id}" type="submit"></button>
                    </form>
                {/if}
            </div>
        {/foreach}
    {foreachelse}
        <div class="m4p-msg m4p-msg--danger" role="alert">{include file='_partials/message-icon.tpl' type='danger'}<p class="m4p-msg__body">{l s='Unfortunately, there are no payment method available.' d='Shop.Theme.Checkout'}</p></div>
    {/foreach}
</div>
