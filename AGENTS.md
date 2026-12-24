# AGENTS.md

Typst package `arxivphernalia`: a preprint template that reproduces the look of LaTeX's `arxiv.sty`. It is meant for Typst Universe and not affiliated with arXiv. The document function is called `arxiv`, and error messages start with that name.

## Layout

- `src/lib.typ`: the public API, nothing but imports. A name that is not listed there is internal.
- `src/article.typ`: `arxiv`, the document function, and `appendix`.
- `src/front-matter.typ`: title, authors, date, abstract, keywords.
- `src/orcid.typ`: parsing and check digit of ORCID iDs, and the icon.
- `src/tables.typ`: booktabs rules.
- `src/bibtex.typ`: `bibtex`, which repairs `.bib` files before Typst reads them.
- `src/checks.typ`: type checks for arguments.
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
  check --package-path=/data @preview/arxivphernalia:0.1.0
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
- Pin every action to a commit hash with the version in a comment, pass `persist-credentials: false` to `actions/checkout`, and give each job only the permissions it needs. Check with `zizmor --persona=pedantic .github`. Downloads in CI are verified by checksum, so update that together with the version.
- Write the README in plain sentences. No marketing, no emojis.

## Traps

- The top edge of `text` is fixed at 0.7em and the bottom edge is the baseline. A distance in `src/` is therefore the baseline distance in LaTeX minus 0.7em of the lower line. Do not move the bottom edge below the baseline to get rounder numbers: rows of equations and labels in CeTZ then overlap.
- A show-set rule for `par` on `heading` makes level 4 headings stop running into the text.
- A `v` in the show rule of a run-in heading splits the paragraph, and `--pdf-standard ua-1` fails.
- `show figure: set block(...)` also applies to blocks inside the figure.
- `show list: set list(...)` also applies to the outer list. The `nested` function in `article.typ` exists for that reason.
- Content in the page header is laid out on every page. A footnote in there advances the footnote counter even if a show rule hides it.
- Citation styles in Typst cannot see `eprint`, which is why `bibtex` turns it into a `url`. They get `school` and `institution` as `authority`, not as `publisher`.
- Do not use `collapse` in `plainnat.csl`. With it, Typst can print a year without its author next to somebody else's name.
- Do not export a function called `bibliography`. It would break `#set bibliography(...)` and `#show bibliography: ...` for users.
- `bibtex` passes its arguments to `read` untouched. That is what makes Typst look for the file next to the user's document and not in the package.
- The linter compiles the examples in the README. An ORCID iD in an example needs a valid check digit, and should not belong to a real person.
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
4. In the fork [Typstphernalia/packages](https://github.com/Typstphernalia/packages), start a branch from the current `main` of [typst/packages](https://github.com/typst/packages). Run `scripts/bundle.sh path/to/packages/packages` from here, commit the new folder and open a pull request. Follow their [guidelines](https://github.com/typst/packages/blob/main/docs/README.md) and fill in their template. The person who opened the previous pull request should open this one too. A published version can never be changed, so get a human's approval before you open it.
