# Installation von `uni-titlepage`

## Installation der Voraussetzungen

Da `uni-titlepage` ein LaTeX-Paket ist, wird natürlich eine TeX-Distribution benötigt. In der Regel hat man die Wahl zwischen [MiKTeX](https://www.miktex.org) und [TeX Live](https://www.tug.org/texlive) bzw. [MacTeX](https://www.tug.org/mactex).

Außerdem benötigt `uni-titlepage` das [KOMA-Script](https://komascript.de)-Paket [`scrbase`](https://ctan.org/pkg/scrbase).
Dieses sollte über den Paketmanager der verwendeten TeX-Distribution installiert werden. Bei [MiKTeX](https://www.miktex.org) ist der Paketmanager in der `MiKTeX Console` zu finden. Ist MiKTeX so konfiguriert, dass Pakete bei erstmaliger Verwendung über eine Online-Verbindung nachinstalliert werden, so genügt es theoretisch, das Paket in einem Dokument mit
```latex
\usepackage{scrbase}
```
zu laden, damit KOMA-Script installiert wird. Man kann aber auch in der `MiKTeX Console` selbst das Paket `koma-script` installieren.

Bei [TeX Live](https://www.tug.org/texlive) wird in der voreingestellten Vollinstallation natürlich auch KOMA-Script installiert. Hat man nur ein minimales LaTeX installiert, muss man das Paket `koma-script` selbst nachinstallieren. Es gibt in TeX Live inzwischen mehrere grafische Verwaltungswertzeuge mit integriertem Paketmanager. Man kann die Installation von KOMA-Script aber auch einfach per
```sh
tlmgr install koma-script
```
bzw.
```sh
sudo tlmgr install koma-script
```
aus einem Terminal starten.

Für [MacTeX](https://www.tug.org/mactex) gilt generell dasselbe wie für TeX Live, da es sich dabei um ein TeX Live mit speziellen Anpassungen für OSX handelt.

## Installation von `uni-titlepage` selbst

Theoretisch gilt für die Installation von `uni-titlepage` dasselbe wie für die [Installation der Voraussetzungen](#installation-der-voraussetzungen). Leider schlägt diese Methoden derzeit noch fehlt, weil die TeX-Distributionen noch kein `uni-titepage` enthalten. Solange das so ist, empfehle ich die Verwendung von [`l3build`](https://www.ctan.org/pkg/l3build). 

### Installation von `l3build`

Dazu muss zunächst das Paket `l3build` installiert sein. Dies geschieht auf die gleiche Weise wie die [Installation der Voraussetzungen](#installation-der-voraussetzungen). Natürlich ist dabei `koma-script` durch `l3build` zu ersetzen.

### Installation von `gh` oder `git`

Bevor die Quellen von `uni-titlepage` von GitHub geklont werden können, benötigt man wahlweise `gh` oder `git`. 

Unter **Windows** kann man dazu zunächst [`gh` installieren](https://github.com/cli/cli#windows).

Für den **Mac** installiert man ebenfalls [`gh`](https://github.com/cli/cli#macos) oder `git`. Letzteres geschieht am besten via [Xcode](https://developer.apple.com/xcode/).

Unter **Linux** installiert man wahlweise `gh` oder `git` einfach über den Paketmanager der Linux-Distribution. Bei Debian basierten Linux-Distributionen geht das mit:
```sh
sudo apt-get install git
```
Bei openSuSE verwendet man stattdessen:
```sh
sudo zypper install git
```

### Klonen von `uni-titlepage`

Um `uni-titlepage` mit `gh` zu klonen gibt man in einem Terminal bzw. der Windows-Eingabeaufforderung den Befehl
```sh
gh repo clone komascript/uni-titlepage
```
ein und wartet das erfolgreiche Klonen ab. Bei Verwendung von `git` lautet der entsprechende Befehl:
```sh
git clone https://github.com/komascript/uni-titlepage.git
```
In beiden Fällen wird ein neues Verzeichnis `uni-titlepage` mit dem Quellcode des Pakets angelegt.

### Bauen und Installieren des Pakets und Bauen der Anleitung

Mit
```sh
cd uni-titlepage
```
wechselt man in das Verzeichnis von `uni-titlepage`. Anschließend erfolgt die Installation mit
```sh
l3build install
```
Zum Schluss erzeugt man mit
```sh
l3build doc
```
die Anleitung einschließlich der PDFs der Beispieldateien. Die Beispieldateien findet man übrigens im Unterverzeichnis `build/unpacked` (bzw. bei Windows `build\unpacked`).


***
This page is also [[available in English|Installation]].