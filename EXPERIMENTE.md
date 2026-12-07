# GeoGebra lokal ausprobieren

Arbeitszweig: `experiments/windows-playground`

Fork: https://github.com/Blacksee007/geogebra

Originalquelle: https://github.com/geogebra/geogebra

## Starten unter Windows

Im Repository in PowerShell ausfuehren:

```powershell
.\dev.ps1
```

Das startet die Web-Entwicklungsfassung auf der lokalen Schnittstelle.
Nach dem Serverstart im GWT-Fenster `suite.html` oder `graphing.html` waehlen.
Die App ist dann ueber `http://127.0.0.1:8888/suite.html` erreichbar.
Der erste Start laedt Build-Abhaengigkeiten und kann laenger dauern.
Zum Beenden im Startfenster Strg+C druecken.

Alternativ die klassische Java-Desktopfassung (Classic 5) starten:

```powershell
.\dev.ps1 -Mode desktop
```

Die beiden Fassungen haben unterschiedliche Oberflaechen.
Die installierte Calculator-Suite-App wird durch diese Befehle nicht ersetzt.

## Kleine Aenderungen

- Oberflaeche der Webfassung: `source/web/web/src/main/java/org/geogebra/web/`
- Farben und Styles: `source/web/web/src/main/resources/scss/`
- HTML-Vorlagen: `source/web/web/src/main/resources/org/geogebra/web/resources/html/`
- Gemeinsame Mathematiklogik: `source/shared/common/src/main/java/org/geogebra/common/`

Java-Aenderungen werden beim Neuladen ueber den GWT-Entwicklungsserver kompiliert.
Fuer Styles kann in einem zweiten Terminal dieser Watcher laufen:

```powershell
.\gradlew.bat -p source/web :web:watchSass
```

Java-Kompilierung pruefen:

```powershell
.\dev.ps1 -Mode check
```

## Git

`origin` ist der eigene Fork, `upstream` ist das GeoGebra-Original.
Die lokale Kopie wurde mit verkuerzter Historie angelegt.
Vor groesseren Vergleichen bei Bedarf mit `git fetch --unshallow upstream`
die Historie nachladen.

Der Zweig `experiments/windows-playground` beginnt beim aktuellen Originalstand.
Bereits vorhandene Zweige des Forks bleiben erhalten.

GeoGebra-Lizenzbedingungen: https://www.geogebra.org/license

