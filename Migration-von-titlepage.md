# Wie von `titlepage` zu `uni-titlepage` migrieren

Die aktuelle Version von `uni-titlepage` ist fast vollständig kompatibel mit dem alten [`titlepage` Projekt](https://komascript.de/titlepage). Lediglich die Option `degree` wurde in `academicgrade` umbenannt. Entsprechend wurden die Anweisungen `\degree` und `\@degree` in `\academicgrad` und `\@academicgrade` umbenannt. Bei der Umstellung von alten Dokumenten auf das neue `uni-titlepage` muss daher die Verwendung der Option und der beiden Befehle entsprechend ersetzt werden. Das gilt ebenso für Titeldefinitionen, die für `titlepage` erstellt wurden.

Alternativ kann man das [Paket `titlepage`](../../uni-titlepage.wiki/files/titlepage.sty) neu als Wrapper-Paket für `uni-titlepage` erstellen:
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
Support gibt es dafür aber nicht.

In jedem Fall ist es nicht möglich das alte `titlepage` parallel zu `uni-titlepage` zu verwenden.

***
This page is also [[available in English|Migration from titlepage]].