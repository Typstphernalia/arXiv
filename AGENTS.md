# AGENTS.md

Typst package `arxiv-unofficial`: a preprint template that reproduces the look of LaTeX's `arxiv.sty`. It is published on Typst Universe from this repository.

## Layout

- `src/lib.typ`: the public API, nothing but imports. A name that is not listed there is internal.
- `src/article.typ`: `arxiv`, the document function, and `appendix`.
- `src/front-matter.typ`: title, authors, date, abstract, keywords.
- `src/orcid.typ`: parsing and check digit of ORCID iDs, and the icon.
- `src/tables.typ`: booktabs rules.
- `assets/plainnat.csl`: the citation style.
- `template/`: what `typst init` copies into a user's project.
- `tests/`: one folder per [tytanic](https://github.com/typst-community/tytanic) test.
- `docs/`: images for the README, excluded from the download.

## Commands

```sh
tt run                                  # run the tests
tt run default                          # run one test
tt update                               # accept the new output as reference
typstyle -i src template tests          # format

# compile the template against the working tree
export TYPST_PACKAGE_PATH=/tmp/typst-packages
scripts/bundle.sh "$TYPST_PACKAGE_PATH"
typst compile template/main.typ /tmp/main.pdf

# the linter that typst/packages runs on submissions
docker run --rm -v "$TYPST_PACKAGE_PATH:/data" ghcr.io/typst/package-check \
  check --package-path=/data @preview/arxiv-unofficial:0.1.0
```

`template/main.typ` imports the package by its `@preview` name, so run `scripts/bundle.sh` again after each change to `src/`. Typst Universe requires that import.

## Rules

- The look is the product. Take lengths from [`arxiv.sty`](https://github.com/kourgeorge/arxiv-style/blob/master/arxiv.sty) and not from taste. If you depart from it on purpose, add the departure to "Differences" in the README.
- Look at the rendered pages before you run `tt update`. The test only knows that something changed.
- The package must work with the `compiler` version in `typst.toml`. CI compiles the template with it.
- Only use fonts that Typst bundles for the defaults. Any other font means a warning for the user and different output on each machine.
- A mistake in the arguments should fail with a message that starts with `arxiv:` and names the bad value. Add a case to `tests/errors`.
- A new option needs a doc comment in `src/article.typ`, a row in the README table and a place in a test.
- Do not add dependencies on other packages without a good reason.
- Write the README in plain sentences. No marketing, no emojis.

## Traps

- `text` has its top and bottom edges set so that they add up to 1em. All spacing in `src/` counts on that, and `leading` is what is left to reach the baseline distance.
- A show-set rule for `par` on `heading` makes level 4 headings stop running into the text.
- `show list: set list(...)` also applies to the outer list. The `nested` function in `article.typ` exists for that reason.
- Content in the page header is laid out on every page. A footnote in there advances the footnote counter even if a show rule hides it.
- Citation styles in Typst cannot see `eprint`. They get `school` and `institution` as `authority`, not as `publisher`.
- `datetime.today()` changes the output daily. Tests need a fixed `date` or `none`.

## Release

1. Set the new version in `typst.toml`, `template/main.typ`, `README.md` and this file. Add an entry to `CHANGELOG.md`.
2. Regenerate the images:

   ```sh
   scripts/bundle.sh "$TYPST_PACKAGE_PATH"
   typst compile --ignore-system-fonts --ppi 250 --pages 1 template/main.typ thumbnail.png
   typst compile --ignore-system-fonts --ppi 110 --pages 1-2 template/main.typ 'docs/page-{p}.png'
   ```

3. Merge, then tag the commit `vX.Y.Z`.
4. In a fork of [typst/packages](https://github.com/typst/packages), run `scripts/bundle.sh path/to/packages/packages` from here, commit the new folder and open a pull request. Follow their [guidelines](https://github.com/typst/packages/blob/main/docs/README.md) and fill in their template. A published version can never be changed, so get a human's approval before you open it.
