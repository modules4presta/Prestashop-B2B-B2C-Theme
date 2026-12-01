{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *}
{$componentName = 'page-loader'}

{block name='page_loader'}
  <div class="page-loader js-page-loader d-none">
    <div role="status">
      <span class="m4p-loader m4p-loader--lg" aria-hidden="true"></span>
      <span class="visually-hidden">{l s='Loading...' d='Shop.Theme.Global'}</span>
    </div>
  </div>
{/block}
