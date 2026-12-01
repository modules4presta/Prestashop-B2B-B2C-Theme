/**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 */

import selectorsMap from '@constants/selectors-map';

const {passwordPolicy: PasswordPolicyMap} = selectorsMap;

export interface PasswordPolicyReturn {
  element: HTMLElement
  cleanup: () => void
}

// 0 empty, 1 too short, 2 below the shop's minimum score, 3 good, 4 strong.
const levelOf = async (input: HTMLInputElement): Promise<number> => {
  if (input.value === '') {
    return 0;
  }

  if (input.validity.tooShort || input.value.length < input.minLength) {
    return 1;
  }

  const {score} = await window.prestashop.checkPasswordScore(input.value);
  const minScore = parseInt(input.dataset.minscore || '3', 10);

  if (score < minScore) {
    return 2;
  }

  return score >= 4 ? 4 : 3;
};

const updateMeter = async (input: HTMLInputElement, meter: HTMLElement, text: HTMLElement): Promise<void> => {
  try {
    const level = await levelOf(input);
    const message = meter.dataset[`text-${level}`] ?? '';

    meter.dataset.level = String(level);
    text.textContent = message;
    input.setCustomValidity(level === 1 || level === 2 ? message : '');
  } catch (error) {
    console.error('Password validation error:', error);
  }
};

/**
 * New password fields ([data-ps-ref="password-field"]): four-bar strength meter with one help line under the field.
 */
const usePasswordPolicy = (): PasswordPolicyReturn | undefined => {
  const element = document.querySelector<HTMLElement>(PasswordPolicyMap.field);
  const input = element?.querySelector<HTMLInputElement>(PasswordPolicyMap.input);
  const target = element?.querySelector<HTMLElement>(PasswordPolicyMap.feedbackTarget);
  const template = document.querySelector<HTMLTemplateElement>(PasswordPolicyMap.template);

  if (!element || !input || !target || !template) {
    return undefined;
  }

  target.replaceChildren(template.content.cloneNode(true));

  const meter = target.querySelector<HTMLElement>(PasswordPolicyMap.feedbackContainer);
  const text = target.querySelector<HTMLElement>(PasswordPolicyMap.meterText);

  if (!meter || !text) {
    return undefined;
  }

  const inputHandler = () => updateMeter(input, meter, text);
  input.addEventListener('input', inputHandler);

  if (input.value !== '') {
    inputHandler();
  }

  return {element, cleanup: () => input.removeEventListener('input', inputHandler)};
};

export default usePasswordPolicy;
