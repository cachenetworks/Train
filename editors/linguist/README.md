# Train on GitHub (Linguist)

[Linguist](https://github.com/github-linguist/linguist) decides which language
GitHub shows for a file. Train is **not in Linguist**, and a pull request now
would be closed: Linguist takes a language once it is widely used, and says so
for "very new or hobby languages". The files here are what that pull request
will need.

## Requirements

From Linguist's [CONTRIBUTING](https://github.com/github-linguist/linguist/blob/main/CONTRIBUTING.md), read 2026-12-24:

| Requirement | State |
|---|---|
| 2000 files per extension on public GitHub, indexed in the last year, without forks | **Not met.** `.carriage`: 98 files |
| Spread over many repositories; the owner's own can be filtered out | **Not met.** Without `cachenetworks`: 24 `.carriage` files, at least 4 of which are another project's; the rest belong to one user |
| An entry in `languages.yml` | Ready: [languages.yml](languages.yml) (`script/update-ids` adds the id) |
| A colour, with a reason | Ready: `#e55c1a`, the orange of the logo; no other language has it |
| A TextMate grammar under an accepted licence | Ready: [train.tmLanguage.json](../vscode/syntaxes/train.tmLanguage.json), MIT. Linguist's grammar compiler accepts it |
| A grammar repository, which Linguist adds as a submodule | Ready: [train-grammar](https://github.com/cachenetworks/train-grammar). Copy the grammar there when it changes here |
| Heuristics where others use the extension | Ready: [heuristics.yml](heuristics.yml), [generic.yml](generic.yml) |
| Real code as samples, not tutorials, small enough for the diff view | Ready, see below |

The counts are from GitHub's code search API. Count again with:

    gh api 'search/code?q=extension:carriage+-user:cachenetworks' --jq .total_count

Only real use counts. Repositories made to raise the number are what the
reviewers look for, and would hurt the request.

## The extensions

`.train` is mostly training data for machine learning, and `.ticket` is used
for many things. So both are listed in `generic.yml`: Linguist then calls such
a file Train only if the heuristic finds a Train declaration in it. `.carriage`
is nearly free. If a reviewer objects to `.train`, ask for `.carriage` alone.

Samples (MIT, from this repository): `railway/map.carriage`,
`railway/order.carriage`, `tests/packages-smoke/src/main.train`, and a ticket
of a published package.

## Checked

With Linguist 9.8.2 and these three files (2026-12-24): all 464 `.train` and 96
`.carriage` files of this repository, and the 15 tickets of the Depot packages,
are Train. Four `.train` data files (libsvm, tagged words, a parse tree, JSON)
and a `.ticket` text file are not.

## Until then

[.gitattributes](../../.gitattributes) makes GitHub highlight Train files with
the Rust grammar, the closest one, without counting them as Rust, and leaves
the generated seeds out of the language bar. Another project can do the same:

    *.train linguist-language=Rust -linguist-detectable
    *.carriage linguist-language=Rust -linguist-detectable
