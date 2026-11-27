{**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 *
 * Strength meter of a new password (design system "Password field"): four bars and one help line,
 * one text per level in data-text-<level>.
 *}
{$passwordMinLength = $configuration.password_policy.minimum_length|default:8}
<template data-ps-ref="password-feedback-template">
  <div
    class="m4p-password-meter"
    data-ps-ref="password-feedback-container"
    data-level="0"
    data-text-0="{l s='At least %s characters. A longer password is safer than special characters.' sprintf=[$passwordMinLength] d='Shop.Theme.Customeraccount'}"
    data-text-1="{l s='Too short – at least %s characters are needed.' sprintf=[$passwordMinLength] d='Shop.Theme.Customeraccount'}"
    data-text-2="{l s='Weak – add a few characters or a word.' d='Shop.Theme.Customeraccount'}"
    data-text-3="{l s='Good password.' d='Shop.Theme.Customeraccount'}"
    data-text-4="{l s='Strong password.' d='Shop.Theme.Customeraccount'}"
  >
    <span class="m4p-password-meter__bars" aria-hidden="true"><i></i><i></i><i></i><i></i></span>
    <p class="m4p-password-meter__text" data-ps-ref="password-meter-text" aria-live="polite">
      {l s='At least %s characters. A longer password is safer than special characters.' sprintf=[$passwordMinLength] d='Shop.Theme.Customeraccount'}
    </p>
  </div>
</template>
