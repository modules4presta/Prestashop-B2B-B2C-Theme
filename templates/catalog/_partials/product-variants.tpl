{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{if isset($groups) && $groups}
  <div class="product__variants js-product-variants">
    {foreach from=$groups key=id_attribute_group item=group}
      {if !empty($group.attributes)}
        {assign var=groupId value="group_{$id_attribute_group}_{$product.id}"}
        {assign var=inputId value="input_{$id_attribute_group}_{$product.id}"}
        {assign var=legendId value="legend_{$id_attribute_group}_{$product.id}"}

        {assign var=selected_attr_name value=''}
        {foreach from=$group.attributes key=id_attribute item=group_attribute}
          {if $group_attribute.selected}
            {assign var=selected_attr_name value=$group_attribute.name}
          {/if}
        {/foreach}

        <fieldset class="product-variant">
          <div class="product-variant__label" style="display:flex;justify-content:space-between;margin-bottom:10px;width:100%;">
            <legend class="form-label product-variant__legend" id="{$legendId}">
              {$group.name}: 
              {if $group.group_type == 'color' && $selected_attr_name}
                <span style="font-size: 13px; color: var(--text-2); font-weight: normal; margin-left: 4px;">
                  <span class="sc-interp">{$selected_attr_name}</span>
                </span>
              {/if}
            </legend>
            {hook h='displaySizeGuide' product=$product}
          </div>

          {if $group.group_type == 'select'}
            <div class="m4p-select">
              <select
                class="visually-hidden js-m4p-select-native"
                id="{$inputId}"
                tabindex="-1"
                aria-hidden="true"
                data-product-attribute="{$id_attribute_group}"
                name="group[{$id_attribute_group}]">
                {foreach from=$group.attributes key=id_attribute item=group_attribute}
                  <option value="{$id_attribute}" {if $group_attribute.selected} selected="selected"{/if}>{$group_attribute.name}</option>
                {/foreach}
              </select>
              <button
                class="m4p-select__button"
                type="button"
                id="{$inputId}_button"
                data-bs-toggle="dropdown"
                data-bs-display="static"
                aria-haspopup="true"
                aria-expanded="false"
                aria-labelledby="{$legendId} {$inputId}_button">
                <span class="m4p-select__value">{$selected_attr_name}</span>
                {include file='_partials/icon.tpl' icon='chevron-down' icon_size=16 icon_class='m4p-select__chev'}
              </button>
              <div class="dropdown-menu m4p-select__menu" role="menu" aria-labelledby="{$legendId}">
                {foreach from=$group.attributes key=id_attribute item=group_attribute}
                  <button
                    type="button"
                    class="dropdown-item m4p-select__option js-m4p-select-option{if $group_attribute.selected} current{/if}"
                    role="menuitemradio"
                    aria-checked="{if $group_attribute.selected}true{else}false{/if}"
                    data-value="{$id_attribute}">
                    {$group_attribute.name}
                    {include file='_partials/icon.tpl' icon='check' icon_size=16 icon_class='m4p-select__check'}
                  </button>
                {/foreach}
              </div>
            </div>
          {elseif $group.group_type == 'color'}
            <div id="{$groupId}" class="product-variant__colors" role="radiogroup" aria-labelledby="{$legendId}">
              {foreach from=$group.attributes key=id_attribute item=group_attribute}
                {assign var=inputId value="input_{$id_attribute_group}_{$id_attribute}_{$product.id}"}
                {assign var=labelId value="label_{$id_attribute_group}_{$id_attribute}_{$product.id}"}

                <div class="product-variant__color input-color">
                  <input 
                    class="input-color__input"
                    type="radio"
                    id="{$inputId}"
                    data-product-attribute="{$id_attribute_group}"
                    name="group[{$id_attribute_group}]"
                    value="{$id_attribute}"
                    aria-labelledby="{$labelId}"
                    {if $group_attribute.selected} checked="checked" aria-checked="true"{/if}
                  >
                  <label
                    class="input-color__label{if $group_attribute.texture} input-color__label--texture{/if}{if $group_attribute.selected} input-color__label--active{/if}"
                    for="{$inputId}"
                  >
                    <span id="{$labelId}"
                      {if $group_attribute.texture}
                        class="color texture {if $group_attribute.selected}active{/if}" style="background-image: url({$group_attribute.texture})"
                      {elseif $group_attribute.html_color_code}
                        class="color {if $group_attribute.selected}active{/if}" style="background-color: {$group_attribute.html_color_code}"
                      {/if}
                    >
                      <span class="visually-hidden">{$group.group_name} - {$group_attribute.name}</span>
                    </span>
                  </label>
                </div>
              {/foreach}
            </div>
          {elseif $group.group_type == 'radio'}
            <div id="{$groupId}" class="product-variant__radios" role="radiogroup" aria-labelledby="{$legendId}">
              {foreach from=$group.attributes key=id_attribute item=group_attribute}
                {assign var=inputId value="input_{$id_attribute_group}_{$id_attribute}_{$product.id}"}
                {assign var=labelId value="label_{$id_attribute_group}_{$id_attribute}_{$product.id}"}

                <div class="product-variant__radio form-check">
                  <input
                    class="form-check-input"
                    type="radio"
                    id="{$inputId}"
                    data-product-attribute="{$id_attribute_group}"
                    name="group[{$id_attribute_group}]"
                    value="{$id_attribute}"
                    aria-labelledby="{$labelId}"
                    {if $group_attribute.selected} checked="checked" aria-checked="true"{/if}
                  >
                  <label for="{$inputId}">
                    <span class="form-check-label" id="{$labelId}"><span class="visually-hidden">{$group.group_name} - </span>{$group_attribute.name}</span>
                  </label>
                </div>
              {/foreach}
            </div>
          {/if}
        </fieldset>
      {/if}
    {/foreach}
  </div>
{/if}
