{**
 * One billing field of the checkout as a cell of the 12-column grid (design: checkout data edit E1).
 * Params: name, span (columns), cls (extra classes). Reads formFields, errors, fv, opcPrefilled, opcFirm.
 *}
{if isset($formFields[$name]) && $formFields[$name].type != 'hidden'}
  {$gField = $formFields[$name]}
  {if $opcPrefilled && isset($fv[$name]) && !$gField.value}{$gField['value'] = $fv[$name]}{/if}
  {if $opcFirm && ($name == 'company' || $name == 'vat_number')}{$gField['required'] = true}{/if}
  <div class="opc-g__c opc-g__c--{$span}{if !empty($cls)} {$cls}{/if}">
    {include file='_partials/form-fields.tpl' field=$gField errors=$errors}
  </div>
{/if}
