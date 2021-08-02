# How to migrate from `titlepage` to` uni-titlepage`

The current version of `uni-titlepage` is almost completely compatible with the old [`titlepage` project](https://komascript.de/titlepage). Only the option `degree` has been renamed to `academicgrade`. Accordingly, the commands `\degree` and` \@degree` have been renamed to `\academicgrad` andv` \@academicgrade`. When converting old documents to the new `uni-titlepage`, the use of the option and the two commands must be replaced accordingly. This also applies to title definitions created for `titlepage`.

Alternatively, the [package `titlepage`](files/titlepage.sty) can be used as a wrapper package for `uni-titlepage`:
```latex
\ProvidesPackage{titlepage}[2021/07/29 v0.6 unsupported compatibility package]
\RequirePackageWithOptions{uni-titlepage}
\DefineFamilyKey[.uni-titlepage.sty]{title}{degree}{%
  \academicgrade{#1}%
  \FamilyKeyStateProcessed
}
\newcommand*{\degree}{\academicgrade}
\newcommand*{\@degree}{\@academicgrade}
\endinput
```
But there is no support for this.

In any case it is not possible to use the old `titlepage` parallel to `uni-titlepage`.


***
Diese Seite ist ebenfalls [[in Deutsch verfügbar|Migration von titlepage]].