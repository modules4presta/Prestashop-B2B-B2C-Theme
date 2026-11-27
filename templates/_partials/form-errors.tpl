{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * With field_id the errors belong to one field: a line under it with the id the field
 * points to through aria-describedby. Without it they are a message above the form.
 *}
{if $errors|count}
  {if isset($field_id)}
    {block name='form_field_error'}
      <div class="m4p-field-error" id="{$field_id}-error">
        {include file='_partials/icon.tpl' icon='circle-alert' icon_size=16}
        <ul>
          {foreach $errors as $error}
            <li>{$error|nl2br nofilter}</li>
          {/foreach}
        </ul>
      </div>
    {/block}
  {else}
  <div class="help-block">
    {block name='form_errors'}
      <div class="alert alert-danger alert-dismissible mt-3" role="alert" tabindex="0">
        {include file='_partials/message-icon.tpl' type='danger'}
        <div class="m4p-msg__body">
          {if $errors|count > 1}
            <p class="m4p-msg__title">
              {l s='There are %d% errors:' sprintf=['%d%' => $errors|count] d='Shop.Notifications.Error'}
            </p>
            <ol>
              {foreach $errors as $error}
                <li>{$error|nl2br nofilter}</li>
              {/foreach}
            </ol>
          {else}
            <p class="m4p-msg__text">{$errors.0|nl2br nofilter}</p>
          {/if}
        </div>
        <button type="button" class="m4p-msg__close" data-bs-dismiss="alert" aria-label="{l s='Close' d='Shop.Theme.Actions'}" title="{l s='Close' d='Shop.Theme.Actions'}">
          {include file='_partials/icon.tpl' icon='x' icon_size=18}
        </button>
      </div>
    {/block}
  </div>
  {/if}
{/if}
