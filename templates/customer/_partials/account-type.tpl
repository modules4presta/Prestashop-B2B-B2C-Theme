{**
 * "Who is the account for?" of m4p_customerverify: one radio row per account type with the line about prices and activation.
 *
 * @param array $field the account_type form field
 *}
{if $field.type === 'hidden'}
  <input type="hidden" name="{$field.name}" value="{$field.value}">
{else}
  <fieldset class="m4p-account-type{if !empty($field.errors)} has-error{/if}">
    <legend class="m4p-account-type__legend">{$field.label}</legend>
    {foreach $m4p_account_type.types as $type => $texts}
      <label class="m4p-account-type__option">
        <input class="form-check-input" type="radio" name="{$field.name}" value="{$type}"{if $type == $field.value} checked{/if}>
        {include file='_partials/icon.tpl' icon={($type == 'company') ? 'building' : 'user'} icon_size=18 icon_class='m4p-account-type__icon'}
        <span class="m4p-account-type__text">
          <span class="m4p-account-type__title">{$texts.title}</span>
          <span class="m4p-account-type__desc">{$texts.text}</span>
        </span>
      </label>
    {/foreach}
    {include file='_partials/form-errors.tpl' errors=$field.errors field_id="field-{$field.name}"}
  </fieldset>
{/if}
