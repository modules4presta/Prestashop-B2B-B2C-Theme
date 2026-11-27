/**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 */

const initVisiblePassword = () => {
  const {Theme} = window;
  const {visiblePassword: visiblePasswordMap} = Theme.selectors;
  const visiblePasswordList = document.querySelectorAll(visiblePasswordMap.visiblePassword);

  visiblePasswordList.forEach((button: HTMLButtonElement) => {
    const input = button?.previousElementSibling as HTMLElement;

    button?.addEventListener('click', () => {
      const visible = input.getAttribute('type') === 'password';
      input.setAttribute('type', visible ? 'text' : 'password');
      button.setAttribute('aria-pressed', String(visible));

      const {textHide, textShow} = button.dataset;

      if (textShow && textHide) {
        button.setAttribute('aria-label', visible ? textHide : textShow);
      }
    });
  });
};

export default initVisiblePassword;
