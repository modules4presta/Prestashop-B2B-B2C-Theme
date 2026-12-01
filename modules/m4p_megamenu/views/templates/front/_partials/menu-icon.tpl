{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Draws the icon of a menu node: a slug the theme sprite carries becomes a
 * <use>, anything else keeps the module's own markup. The map holds the slugs
 * the picker offers and the sprite ships; it is written by make_lucide_icons.py
 * in guidelines/open-source, so change the list there, not this block.
 *}
{assign var=m4p_sprite value=[
  'award' => true, 'bike' => true, 'boxes' => true, 'clock' => true, 'credit-card' => true,
  'gift' => true, 'glasses' => true, 'hard-hat' => true, 'headphones' => true, 'heart' => true,
  'lock' => true, 'mail' => true, 'map-pin' => true, 'mountain' => true, 'package' => true,
  'percent' => true, 'phone' => true, 'route' => true, 'settings' => true,
  'shield-check' => true, 'shirt' => true, 'shopping-bag' => true, 'shopping-cart' => true,
  'star' => true, 'store' => true, 'tag' => true, 'tags' => true, 'toolbox' => true,
  'truck' => true, 'users' => true, 'wrench' => true, 'zap' => true
]}
{if isset($m4p_sprite[$node.icon])}{include file='_partials/icon.tpl' icon=$node.icon|escape:'html':'UTF-8' icon_size=18 icon_class='m4p-menu__icon'}{elseif $node.icon_svg}{$node.icon_svg nofilter}{/if}
