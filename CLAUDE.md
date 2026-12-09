# Mémoire du projet : shorts The Process (Bognin « Parfait »)

Lire aussi : `videos/shorts/DIRECTIVES.md` (toutes les règles de montage, à respecter) et `videos/shorts/TITRES.md`.

## Contexte
- Utilisateur : Patrick, monteur. Client : Bognin Parfait, @the_process.io (coach de coachs). ADN : moderne, sobre, classe, épuré.
- Branche de travail : `claude/wizardly-newton-u6b79q`. Commit + push à chaque étape. Pas de PR sans demande.
- Patrick a peu de quota : réponses courtes, peu d'exploration.

## État (27 novembre 2026)
- 11 shorts v5 rendus : `videos/shorts/sN/renders/*_reel_v5_livraison.mp4`.
- **Référence validée par Bognin : s1 SÉANCE v4** (commit `f77f1ea`, `videos/shorts/s1/index.html` de ce commit) : titre en haut au-dessus de la tête, sobre, sans viseur REC.
- **Fait le 27 nov.** : s2 SILENCE v6 et s3 LÉGITIME v6 montés au préréglage s1 v4 (specs `"preset":"s1v4"`, titre en haut classique, pas d'accroche gadget, LÉGITIME dans la bande au lieu de derrière la tête). Reflet vert corrigé dans `grade.txt`. Artefact de validation : https://claude.ai/artifact/USDsWhdFeWPERaVBk76AsY (source `videos/shorts/validation/`, commentaires en base `comments`, statuts `status`).
- Rushes : dossier Dropbox « osmo » (22 Go, zip à la volée) : https://www.dropbox.com/scl/fo/ipbxnlrtwzzoxt98ozw1u/AHVcPkKoTldcWyPW70dMVAU?rlkey=ncnc4dldekof4qj9mp7tu5uo3&dl=1 — extraire seulement les rushes utiles en flux (fichiers stockés sans compression).
- **9 déc.** : s4 COURAGE, s5 TIMIDE, s6 JANVIER montés en v8 (modèle des retours de Parfait) et ajoutés à la page de validation. Appel `cut.py` : le 5e argument est le CONTENU de grade.txt (`"$(cat grade.txt)"`).
- **Demande initiale** : appliquer le préréglage de s1 v4 à DEUX autres shorts, puis livrer les 3 vidéos dans un artefact de validation où Parfait commente (lecteur, « commenter à cet instant », statut par vidéo, historique des versions ; commentaires en base partagée ; vidéos de relecture 720p ≈ 5 Mo).
- À corriger aussi : reflet vert des LED sur la peau (menton/cou) ; s6 compte à rebours « 60 jours avant 2027 » devenu faux ; relecture complète des sous-titres ; couvertures sans animation ; fichiers 4:5 > 50 Mo ; police Callum Slanted manquante (Montserrat italique en attendant).

## Pipeline (`work/shorts/`)
- `cut.py spec rt rushes out grade` : découpe + son (gain mesuré, pas de loudnorm dynamique). `reaudio.py` : refait seulement le son.
- `build.py spec words.json dir` : composition HyperFrames (index.html). `vhooks.py` : accroches visuelles.
- `finalize.sh dir MOTCLE date version` : rendu 9:16, 4:5, couvertures, -14 LUFS. Puis encodage livraison crf 21.
- `faces.py` : position du visage (faces.json). Specs : `work/shorts/specs/sN.json`.
- Transcriptions sauvegardées : `work/shorts/rt/*.json` ; liste des rushes : `work/shorts/rt/RUSHES.txt`.
- Les rushes (≈10 Go, Dropbox de Bognin) et les modèles (sherpa-onnx Parakeet, rvm.onnx) ne sont PAS dans git : les retélécharger (demander les liens Dropbox à Patrick). Dépendances : `opencv-python-headless<5`, `onnxruntime`, `sherpa-onnx`, Node (npx hyperframes).
- Le `cut.mp4` de chaque short est ignoré par git : sans rushes, impossible de rerendre. Priorité au démarrage : récupérer les rushes.
