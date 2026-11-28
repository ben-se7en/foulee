# Foulée

Analyse locale de séances de sport (course, natation, randonnée, surf) à partir des fichiers exportés des montres : `.FIT`, `.GPX`, `.TCX`, et les archives `.zip` / `.gz` qui les contiennent (Garmin Connect, Suunto, archive Strava).

- Tout reste dans le navigateur (IndexedDB) : rien n'est envoyé sur un serveur.
- Carte avec fond OpenStreetMap / CARTO, allure, FC, altitude synchronisées, zones FC, distribution d'allure (VAP), temps au km, meilleurs efforts, records, charge d'entraînement (condition / fatigue / fraîcheur), courses correspondantes.

L'appli tient dans un seul fichier, `index.html`, servi par GitHub Pages. Les fichiers .FIT sont lus avec le SDK FIT officiel de Garmin (`@garmin/fitsdk`), chargé depuis jsDelivr.
