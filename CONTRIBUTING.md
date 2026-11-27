# Contributing

Thanks for taking the time to help.

## Reporting bugs

Open an issue with the bug template. Include the theme version, the PrestaShop and PHP versions, the sales model (B2B, B2C or mixed), the browser and the steps to reproduce. A screenshot and the errors from the browser console or `var/logs/` help a lot.

## Keeping a fork up to date

```bash
git remote add upstream https://github.com/modules4presta/Prestashop-B2B-B2C-Theme.git
git fetch upstream --tags
git merge v<version>
```

Merge release tags rather than `main`: a tag is the code of a published release.

## Pull requests

1. Branch off `main` (`fix/...`, `feat/...`, `chore/...`).
2. Keep the change focused; unrelated cleanups belong in their own pull request.
3. Styles: change design tokens in `assets/css/custom/tokens.css` before adding new values; one stylesheet per section, registered in `config/theme.yml`.
4. Icons: use a slug from the SVG sprite (`docs/icons.md`); no icon fonts.
5. JavaScript: edit `src/`, then run `npm run build` and `npm run lint`. Do not edit `assets/js/theme.js` by hand.
6. Texts: English in the templates, Polish in `translations/`, updated in the same pull request.
7. Add a `CHANGELOG.md` entry when the change is visible to shop owners or customers.
8. Describe what changed and how you tested it: PrestaShop version, sales model, desktop and phone.

Comments and documentation are in English. Keep them short: comment the non-obvious parts only.

## For maintainers

The theme is developed in the Modules4Presta store and copied to this repository for each release. Port a merged pull request to the store before the next copy, or the copy will overwrite it.

## License

By contributing you agree that your work is published under the AFL-3.0 license of this repository.
