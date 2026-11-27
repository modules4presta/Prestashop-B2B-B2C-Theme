{**
 * Empty cart, on the cart page and in the header mini cart.
 *
 * @param string $empty_tag    title element
 * @param string $empty_class  extra classes
 *}
{if $customer.is_logged}
  {include file='components/empty-state.tpl'
    empty_icon='shopping-cart'
    empty_title={l s='Your cart is empty' d='Shop.Theme.Global'}
    empty_text={l s='Reorder from your order history or browse the catalog.' d='Shop.Theme.Global'}
    empty_primary_url=$urls.pages.history
    empty_primary_icon='rotate-ccw'
    empty_primary_label={l s='Order history' d='Shop.Theme.Customeraccount'}
    empty_secondary_url=$urls.pages.index
    empty_secondary_label={l s='Continue shopping' d='Shop.Theme.Actions'}
  }
{elseif $m4p_shop.b2c|default:false}
  {include file='components/empty-state.tpl'
    empty_icon='shopping-cart'
    empty_title={l s='Your cart is empty' d='Shop.Theme.Global'}
    empty_text={l s='Browse the catalog and add products to the cart.' d='Shop.Theme.Global'}
    empty_primary_url=$urls.pages.index
    empty_primary_label={l s='Continue shopping' d='Shop.Theme.Actions'}
  }
{else}
  {include file='components/empty-state.tpl'
    empty_icon='shopping-cart'
    empty_title={l s='Your cart is empty' d='Shop.Theme.Global'}
    empty_text={l s='Prices and ordering after logging in to a company account.' d='Shop.Theme.Global'}
    empty_primary_url="{$urls.pages.authentication}?back={$urls.current_url|urlencode}"
    empty_primary_rel='nofollow'
    empty_primary_label={l s='Sign in' d='Shop.Theme.Actions'}
    empty_secondary_url=$m4p_header.registration_url|default:$urls.pages.register
    empty_secondary_label={l s='Become a customer' d='Shop.Theme.Global'}
  }
{/if}
