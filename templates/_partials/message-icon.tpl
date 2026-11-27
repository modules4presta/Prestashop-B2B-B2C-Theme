{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Status icon of a message (.m4p-msg): {include file='_partials/message-icon.tpl' type='danger'}
 * type: success, danger, warning, info.
 *}
{$messageIcons = ['success' => 'circle-check', 'danger' => 'circle-alert', 'warning' => 'triangle-alert', 'info' => 'info']}
{$messageType = $type|default:'info'}
{include file='_partials/icon.tpl' icon=$messageIcons[$messageType] icon_class='m4p-msg__icon'}
