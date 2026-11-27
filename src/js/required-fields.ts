/**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 */

type Field = HTMLInputElement | HTMLSelectElement | HTMLTextAreaElement;

// Same markup as _partials/icon.tpl renders for the server-side field error.
const ERROR_ICON = '<svg class="m4p-icon" width="16" height="16" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><use href="#i-circle-alert"></use></svg>';

const errorId = (field: Field) => `${field.id}-error`;

const clearError = (field: Field) => {
  const id = errorId(field);
  const describedBy = (field.getAttribute('aria-describedby') ?? '').split(' ').filter((token) => token && token !== id);

  document.getElementById(id)?.remove();
  field.removeAttribute('aria-invalid');

  if (describedBy.length) {
    field.setAttribute('aria-describedby', describedBy.join(' '));
  } else {
    field.removeAttribute('aria-describedby');
  }
};

const showError = (field: Field, message: string) => {
  clearError(field);

  const error = document.createElement('div');
  const describedBy = field.getAttribute('aria-describedby');

  error.className = 'm4p-field-error';
  error.id = errorId(field);
  error.innerHTML = `${ERROR_ICON}<ul><li></li></ul>`;
  (error.querySelector('li') as HTMLLIElement).textContent = message;
  (field.closest('.mb-3, .mb-0') ?? field.parentElement)?.append(error);

  field.setAttribute('aria-invalid', 'true');
  field.setAttribute('aria-describedby', describedBy ? `${describedBy} ${error.id}` : error.id);
};

const requiredFieldsOf = (form: HTMLFormElement) => Array.from(
  form.querySelectorAll<Field>('input[required]:not([type="radio"]), select[required], textarea[required]'),
);

const isEmpty = (field: Field) => (
  field instanceof HTMLInputElement && field.type === 'checkbox' ? !field.checked : !field.value.trim()
);

// The field's own text (set by modules) wins over the form's per-name text; checkboxes share one form text.
const messageFor = (form: HTMLFormElement, field: Field) => field.dataset.requiredMessage
  ?? form.getAttribute(`data-required-${field.name}`)
  ?? (field.type === 'checkbox' ? form.dataset.requiredCheckbox : undefined)
  ?? field.validationMessage;

/**
 * Forms with novalidate and data-ps-action="required-fields": empty required fields get the
 * theme's field error instead of the browser bubble; a hidden [data-reveal-on-error] box around one opens.
 */
const initRequiredFields = () => {
  const {requiredFields: requiredFieldsMap} = window.Theme.selectors;
  const forms = document.querySelectorAll<HTMLFormElement>(requiredFieldsMap.form);

  // Delegated: a field can become required after load (the account type switches the company fields).
  const clearFilled = (event: Event) => {
    const field = event.target as Field;

    if (field.required && !isEmpty(field)) {
      clearError(field);
    }
  };

  forms.forEach((form) => {
    form.addEventListener('input', clearFilled);
    form.addEventListener('change', clearFilled);
  });

  // Capture on window runs before m4p_recaptcha's document listener, so no token is fetched for an incomplete form.
  window.addEventListener('submit', (event) => {
    const form = event.target as HTMLFormElement;

    if (!form.matches?.(requiredFieldsMap.form)) {
      return;
    }

    const emptyFields = requiredFieldsOf(form).filter(isEmpty);

    emptyFields.forEach((field) => {
      field.closest<HTMLElement>('[data-reveal-on-error]')?.removeAttribute('hidden');
      showError(field, messageFor(form, field));
    });

    if (!emptyFields.length) {
      return;
    }

    event.preventDefault();
    event.stopImmediatePropagation();
    emptyFields[0].focus();
  }, true);
};

export default initRequiredFields;
