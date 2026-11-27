{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Five stars from the sprite, filled up to the whole grade (data-grade, 0–5):
 *
 *   {include file='_partials/rating-stars.tpl' stars_grade=4 stars_label='Ocena 4 na 5'}
 *
 * stars_grade may be a placeholder that a script replaces (the review prototype).
 *}
<span class="m4p-stars" data-grade="{$stars_grade}" role="img" aria-label="{$stars_label}">{for $i=1 to 5}{include file='_partials/icon.tpl' icon='star' icon_size=$stars_size|default:16 icon_class='m4p-stars__star'}{/for}</span>
