{**
 * GUS lookup markup with the theme's icons: button next to the NIP field, result block
 * (design system "Lookup result block") and the field error.
 *}
<template id="m4p-gus-button">
  <button type="button" class="btn m4p-gus__button" data-m4p-gus-button data-busy-label="{l s='Fetching data…' d='Modules.M4pgetfromgus.Shop'}">
    {include file='_partials/icon.tpl' icon='search' icon_size=18}
    <span data-m4p-gus-label>{l s='Fetch data from GUS' d='Modules.M4pgetfromgus.Shop'}</span>
  </button>
</template>
<template id="m4p-gus-result">
  <div class="m4p-gus__result" role="status">
    <p class="m4p-gus__title">{include file='_partials/icon.tpl' icon='check' icon_size=18}{l s='Company found in GUS' d='Modules.M4pgetfromgus.Shop'}</p>
    <dl class="m4p-gus__rows">
      <div><dt>{l s='Name' d='Modules.M4pgetfromgus.Shop'}</dt><dd data-m4p-gus-name></dd></div>
      <div><dt>{l s='Address' d='Modules.M4pgetfromgus.Shop'}</dt><dd data-m4p-gus-address></dd></div>
    </dl>
    <button type="button" class="m4p-gus__edit" data-m4p-gus-edit>{include file='_partials/icon.tpl' icon='pencil' icon_size=16}{l s='Correct the company name' d='Modules.M4pgetfromgus.Shop'}</button>
  </div>
</template>
<template id="m4p-gus-error">
  <div class="m4p-field-error">{include file='_partials/icon.tpl' icon='circle-alert' icon_size=16}<ul><li data-m4p-gus-message></li></ul></div>
</template>
