/**
 * For the full copyright and license information, please view the LICENSE
 * file that was distributed with this source code.
 */

const DISMISS_PREFIX = 'm4p_dismiss_';

const readFlag = (key: string): boolean => {
  try {
    return window.localStorage.getItem(DISMISS_PREFIX + key) === '1';
  } catch {
    return false;
  }
};

const writeFlag = (key: string): void => {
  try {
    window.localStorage.setItem(DISMISS_PREFIX + key, '1');
  } catch {
    // Private mode: the note comes back on the next page, which is acceptable.
  }
};

// Notes rendered hidden with data-m4p-dismiss="<key>" show until the visitor closes them once.
const showDismissibleNotes = (): void => {
  document.querySelectorAll<HTMLElement>('[data-m4p-dismiss]').forEach((note) => {
    note.hidden = readFlag(note.dataset.m4pDismiss || '');
  });
};

// The drawer button repeats the toolbar count, which the faceted search re-renders after each filter.
const syncResultCount = (): void => {
  const count = document.querySelector('.listing-toolbar__count')?.textContent?.trim();

  if (count) {
    document.querySelectorAll<HTMLElement>('[data-facet-results]').forEach((target) => {
      target.textContent = count;
    });
  }
};

const filterFacet = (input: HTMLInputElement): void => {
  const body = input.closest<HTMLElement>('[data-facet-limit]');

  if (!body) {
    return;
  }

  const query = input.value.trim().toLocaleLowerCase();
  body.classList.toggle('is-searching', query !== '');
  body.querySelectorAll<HTMLElement>('li').forEach((item) => {
    item.hidden = query !== '' && !(item.textContent || '').toLocaleLowerCase().includes(query);
  });
};

/**
 * Listing extras: search and "show all" inside long filter groups, and dismissible notes.
 * Delegated from the document, so they survive the faceted search re-rendering the panel.
 */
export default function initListingExtras(): void {
  showDismissibleNotes();

  document.addEventListener('input', (event) => {
    const input = event.target as HTMLElement;

    if (input instanceof HTMLInputElement && input.matches('[data-facet-search]')) {
      filterFacet(input);
    }
  });

  document.addEventListener('click', (event) => {
    const target = event.target as HTMLElement;
    const more = target.closest<HTMLButtonElement>('[data-facet-more]');

    if (more) {
      more.closest('[data-facet-limit]')?.classList.add('is-all');
      more.hidden = true;

      return;
    }

    const close = target.closest<HTMLElement>('[data-m4p-dismiss-close]');
    const note = close?.closest<HTMLElement>('[data-m4p-dismiss]');

    if (note) {
      note.hidden = true;
      writeFlag(note.dataset.m4pDismiss || '');
    }
  });

  window.prestashop?.on?.('updateProductList', () => window.requestAnimationFrame(() => {
    showDismissibleNotes();
    syncResultCount();
  }));
}
