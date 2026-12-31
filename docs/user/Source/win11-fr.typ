// Converted from the Markdown Windows 11 French guide — keep in sync with win11-en.typ.
#import "theme.typ": callout, shot-todo

= Avant de commencer
<avant-de-commencer>

#strong[Unitor Win64 Bridge] permet d’utiliser une interface MIDI #strong[Emagic MT4] sous #strong[Windows 64 bits]. Après le rachat d’Emagic par Apple en juillet 2002, aucun pilote officiel n’existe pour un Windows moderne 64 bits. Le dernier pilote Windows d’Emagic ne prenait en charge que les systèmes #strong[32 bits] (Windows 98 / 2000 / XP).

Ce projet source-available (Ten Square Software) est un effort #strong[hobby] communautaire : sources publiques sur GitHub, #strong[pas] de certificat de signature payant, et #strong[pas] de promesse que l’installation seule réussit toujours sur un PC tout neuf.

#callout[
  #strong[Langue de l’installeur et du Companion] — L’assistant d’installation et la fenêtre #strong[Unitor Win64 Companion] s’affichent en #strong[anglais]. Les libellés cités ci-dessous reprennent exactement le texte à l’écran. Édition anglaise : #emph[Unitor Win64 Bridge — Windows 11 User Guide] (PDF).
]

== Ce que couvre cette version
<ce-que-couvre-cette-version>

- La #strong[MT4] fonctionne maintenant : c’est le modèle testé et documenté.
- La prise en charge de l’#strong[AMT8] est prévue bientôt.
- L’#strong[Unitor8] d’origine n’a pas d’USB : ce Bridge ne peut pas l’utiliser.
- L’#strong[Unitor8 mk2] reste possible plus tard : c’est le modèle USB.
- Cette version ne présente #strong[pas] encore l’AMT8 ni l’Unitor8 mk2 comme pris en charge.

== Deux éditions du Bridge
<deux-editions-du-bridge>

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    table.header([Édition], [Windows], [Comment le MIDI arrive], [Installation]),
    [#strong[Ce guide]], [#strong[Windows 11]], [#strong[Windows MIDI Services] (intégré)], [Relativement simple],
    [Autre guide], [#strong[Windows 10]], [#strong[virtualMIDI] (Tobias Erichsen) — à installer soi-même], [Plus technique],
  ),
  kind: table,
)

Cette édition Windows 11 est en général la plus simple si votre PC le permet. virtualMIDI #strong[n’est jamais] redistribué avec le Bridge. Le guide Windows 10 explique pourquoi et comment.

PC sous Windows 10 ? Ouvrez le #emph[Guide utilisateur Windows 10] (PDF). La page de choix reste `docs/user/README.md` dans le dépôt.

= Vérifier les prérequis
<verifier-les-prerequis>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Besoin], [Détail]),
    [#strong[Ordinateur]], [#strong[Windows 11], #strong[64 bits], avec #strong[Windows MIDI Services] disponible],
    [#strong[Matériel]], [Une interface MIDI #strong[Emagic MT4]],
    [#strong[Pilote MIDI tiers]], [#strong[Non requis] — vous #strong[n’installez pas] virtualMIDI],
  ),
  kind: table,
)

Si Windows MIDI Services manque, le Bridge #strong[refuse] de faire croire que tout va bien alors qu’aucun port MIDI n’apparaît. Mettez Windows à jour, ou utilisez l’édition Windows 10 si c’est votre machine.

== Logiciels utiles ensuite
<logiciels-utiles-ensuite>

Pour les essais du quotidien, ouvrez #strong[votre logiciel de musique habituel] (votre DAW) — par exemple Ableton Live, Cubase, Reaper, Bitwig. Tout éditeur capable d’envoyer et recevoir des notes MIDI, des CC ou des messages SysEx convient pour un premier essai.

= Installer le Bridge
<installer-le-bridge>

Téléchargez l’installateur depuis la page #link("https://github.com/tensquaresoftware/unitor-win64-bridge/releases")[Releases] de ce projet — pas un miroir au hasard. Le nom ressemble à :

`unitor-win64-bridge-0.1.0-win11-wms-setup.exe`

+ Branchez la #strong[MT4] (alimentation + USB) #strong[avant] ou pendant l’installation — l’assistant #strong[ne s’arrête pas] pour vous le demander.
+ Lancez le programme d’installation.
+ Acceptez le dossier proposé, en général : \
  `C:\Program Files\Ten Square Software\Unitor Win64 Bridge\`
+ Acceptez l’élévation Administrateur #strong[une fois].
+ Attendez un titre clair : #strong[Installation successful]. Si un contrôle a échoué, le titre est #strong[Installation incomplete] — ce n’est #strong[pas] une install réussie.

#shot-todo[
  #strong[Capture à ajouter plus tard.] Pages de fin d’installation : #strong[Installation successful], et le cas d’échec #strong[Installation incomplete].
]

L’installation réussit quand Windows 11 + Windows MIDI Services sont disponibles, l’association USB (WinUSB) et le démarrage automatique sont OK. Si, après installation, votre DAW ne propose aucun port `MT4 In` / `MT4 Out`, ce n’est #strong[pas] une installation réussie. Reprenez le dépannage plutôt que d’ignorer une liste vide.

#callout[
  #strong[Un seul programme d’installation à la fois.] Les éditions Windows 11 et Windows 10 partagent la #strong[même identité produit Windows]. En installer une #strong[remplace] l’autre sous Program Files et réécrit le démarrage automatique.
]

#strong[WinUSB] est déjà dans Windows. Sur un PC neuf, Windows refuse souvent d’associer tout seul la MT4 à ce pilote, faute de #strong[catalogue de confiance] (#emph[trusted catalog]) signé — ce projet n’en fournit pas.

Si l’étape WinUSB #strong[réussit], l’USB est prêt. Si elle #strong[échoue], suivez #link(<associer-la-mt4-a-winusb>)[Associer la MT4 à WinUSB].

= Passer l’avertissement Windows SmartScreen
<passer-lavertissement-windows-smartscreen>

Windows peut afficher #strong[Microsoft Defender SmartScreen] (« Windows a protégé votre PC »). Cela peut arriver pour un fichier #strong[non signé], ou signé mais #strong[pas encore] crédité par la réputation. Un avertissement #strong[ne] signifie #strong[pas] automatiquement un malware.

#strong[Ne continuez que si vous avez téléchargé l’installateur depuis les Releases de ce projet.]

Pour vérifier la signature : clic droit → #strong[Propriétés] → #strong[Signatures numériques]. Si l’onglet manque, le fichier est en général #strong[non signé]. Ce projet communautaire n’achète pas de certificat Authenticode, dont le coût annuel est très élevé.

Quand la politique du PC le permet :

+ Choisissez #strong[Informations complémentaires] (#strong[More info] si Windows est en anglais).
+ Choisissez #strong[Exécuter quand même] (#strong[Run anyway]).

#shot-todo[
  #strong[Capture à ajouter plus tard.] Fenêtre SmartScreen « Windows a protégé votre PC », avec #strong[Informations complémentaires] ouvert et #strong[Exécuter quand même] visible.
]

Autre piste : clic droit → #strong[Propriétés] → cochez #strong[Débloquer] si affiché, puis Appliquer / OK.

Ne désactivez pas SmartScreen globalement. Sur un PC géré, #strong[Exécuter quand même] peut être bloqué.

= Utiliser le démarrage automatique
<utiliser-le-demarrage-automatique>

Après l’installation, #strong[Unitor Win64 Bridge] se lance tout seul quand vous ouvrez votre session Windows. Ce n’est #strong[pas] un service Windows pour tous les comptes : c’est un programme lié #strong[à votre compte utilisateur].

Une fois connecté (ou après avoir branché la MT4), Windows devrait proposer les ports #strong[`MT4 In 1`], #strong[`MT4 In 2`], #strong[`MT4 Out 1`] … #strong[`MT4 Out 4`]. Vous pouvez aussi lancer #strong[Unitor Win64 Bridge] depuis le menu Démarrer.

Le même dossier du menu Démarrer contient #strong[Unitor Win64 Companion]. Après connexion, le Companion reste une icône près de l’horloge ; la fenêtre ne s’ouvre pas tant que vous ne cliquez pas l’icône. Décochez #strong[Start with Windows] dans le Companion si vous le voulez seulement depuis le menu Démarrer. Cette case ne coupe pas le démarrage automatique du Bridge.

#shot-todo[
  #strong[Capture à ajouter plus tard.] Dossier du menu Démarrer Unitor Win64 Bridge, avec le Bridge, le Companion et Unregister Auto-Start.
]

Pour #strong[désactiver] le démarrage automatique : dans le menu Démarrer, ouvrez le dossier du Bridge et choisissez #strong[Unregister Auto-Start]. Cela #strong[ne] coupe #strong[pas] #strong[Start with Windows] du Companion.

La désinstallation retire le démarrage automatique #strong[seulement] pour l’utilisateur Windows qui désinstalle. Sur un autre compte, connectez-vous et choisissez #strong[Unregister Auto-Start] (ou lancez `Bridge.exe --unregister-auto-start`). Pour le Companion, décochez #strong[Start with Windows] #strong[avant] de désinstaller. Après désinstallation, cet autre compte peut encore essayer de lancer un Companion déjà retiré à la connexion — désactivez #strong[Unitor Win64 Companion] dans Paramètres → Applications → Démarrage.

L’association WinUSB peut laisser des restes dans le #strong[Driver Store] après désinstallation. C’est un résidu Windows, pas un « fantôme » de ports MIDI du Bridge.

= Lire les voyants de la MT4
<lire-les-voyants-de-la-mt4>

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([Voyant], [Couleur], [À quoi ça sert]),
    [#strong[MIDI In]], [Rouge], [Clignote quand la MT4 #strong[reçoit] du MIDI],
    [#strong[MIDI Out]], [Vert], [Clignote quand la MT4 #strong[envoie] du MIDI],
    [#strong[Patch]], [Rouge], [Lié au mode Patch de la MT4 (hors usage courant de cette version)],
    [#strong[USB]], [Orange], [En général : MT4 alimentée côté USB et lien avec l’ordinateur actif],
  ),
  kind: table,
)

Si le voyant #strong[USB] orange reste éteint alors que le câble est branché, vérifiez l’alimentation, le câble USB, puis que le Bridge tourne.

#shot-todo[
  #strong[Capture à ajouter plus tard.] Façade de la MT4, avec les voyants MIDI In, MIDI Out, Patch et USB légendés.
]

= Faire un premier essai MIDI
<faire-un-premier-essai-midi>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Sens], [Noms sous Windows]),
    [#strong[Entrées]], [`MT4 In 1`, `MT4 In 2`],
    [#strong[Sorties]], [`MT4 Out 1` … `MT4 Out 4`],
  ),
  kind: table,
)

+ Confirmez #link(<installer-le-bridge>)[l’installation du Bridge] et #link(<utiliser-le-demarrage-automatique>)[le démarrage automatique] (ou lancez le Bridge une fois).
+ Branchez la MT4.
+ Ouvrez #strong[votre DAW habituel].
+ Activez au moins #strong[`MT4 In 1`] et #strong[`MT4 Out 1`].
+ Envoyez des notes (ou des contrôleurs) et vérifiez l’autre sens.

#shot-todo[
  #strong[Capture à ajouter plus tard.] Page MIDI d’un DAW listant `MT4 In 1`, `MT4 In 2`, et `MT4 Out 1` … `MT4 Out 4`.
]

== Réveiller le Computer Mode
<reveiller-le-computer-mode>

La MT4 a un état appelé #strong[Computer Mode] : elle doit « se réveiller » pour bien parler à l’ordinateur. Envoyez d’abord un peu de #strong[MIDI ordinaire] — quelques notes, ou un mouvement de molette / curseur (CC) — depuis votre DAW vers un port #strong[`MT4 Out`].

Ensuite seulement, lancez un échange SysEx. #strong[Le SysEx seul ne réveille pas] le Computer Mode.

== Plusieurs applications à la fois
<plusieurs-applications-a-la-fois>

#strong[Ableton Live] et #strong[MIDI-OX] peuvent ouvrir les mêmes ports `MT4 In` / `MT4 Out` en même temps sur ce chemin Windows MIDI Services. Le Bridge #strong[n’ajoute pas] de verrou « un seul client ».

Ne partez #strong[pas] d’un plafond fixe « environ huit clients » sous Windows MIDI Services : ce chiffre vient du chemin #strong[Windows 10 / virtualMIDI]. Sous Windows 11, #strong[deux] hôtes en même temps est la barre de confort prouvée pour ce guide.

Si un programme refuse d’ouvrir un port déjà pris, ou affiche « exclusive », « exclusive mode » ou « device in use » :

+ C’est en général un réglage #strong[hôte / Windows] — #strong[pas] un échec de politique Bridge. Désactivez les options MIDI exclusives dans la DAW si elles existent.
+ Fermez l’autre DAW / éditeur qui tient encore le port, puis rescanner le MIDI.
+ Si le voyant #strong[Patch] est allumé et le voyant #strong[USB] éteint, ou si le MIDI s’arrête dans #strong[toutes] les apps d’un coup : suivez #link(<retablir-le-midi-quand-il-est-coince>)[Rétablir le MIDI quand il est coincé]. Utilisez #strong[Restart Bridge Session] dans le Companion. Ne relancez pas le Bridge ensuite.

= Faire un premier essai SysEx
<faire-un-premier-essai-sysex>

+ Bridge en cours ; ports visibles.
+ Envoyez un court message MIDI ordinaire pour le Computer Mode.
+ Dans #strong[votre DAW] ou l’éditeur de votre synthé, sélectionnez les ports et terminez un court échange SysEx (par exemple avec #link("https://github.com/tensquaresoftware/matrix-control")[Matrix-Control], développé par Ten Square Software).

Si vous #strong[débranchez la MT4 au milieu] d’un dump : rebranchez, rescanner le MIDI, relancez la session si besoin, puis recommencez le SysEx. Un redémarrage Windows #strong[n’est pas] le correctif normal.

= Résoudre les problèmes courants
<resoudre-les-problemes-courants>

== Windows MIDI Services manquant
<windows-midi-services-manquant>

Si l’installateur refuse de démarrer, ou si les ports restent vides :

+ Fermez le DAW et quittez #strong[Unitor Win64 Bridge].
+ #strong[Redémarrez] le PC.
+ Après connexion, ouvrez #strong[Paramètres → Windows Update] et installez les mises à jour en attente.
+ Si Microsoft propose une activation #strong[Windows MIDI Services] / MIDI, suivez cette interface — #strong[pas] de PowerShell Admin sur cette édition destinée aux musiciens.
+ Relancez l’installateur Windows 11, ou le Bridge une fois, puis rescanez le MIDI dans le DAW.

PC sous Windows 10 ? Utilisez le #emph[Guide utilisateur Windows 10] (PDF).

== Associer la MT4 à WinUSB
<associer-la-mt4-a-winusb>

L’installateur indique qu’il n’a pas pu associer la MT4 à WinUSB ; l’installation est souvent annulée, avec le titre #strong[Installation incomplete]. Sur un PC neuf, Windows refuse souvent le paquet faute de #strong[catalogue de confiance]. Dans ce cas, utilisez l’outil gratuit #link("https://zadig.akeo.ie/")[Zadig].

=== Avant de commencer
<zadig-avant-de-commencer>

+ Branchez la #strong[MT4] (alimentation + USB).
+ Si possible, débranchez temporairement d’autres périphériques USB peu utiles.
+ Téléchargez Zadig depuis le site officiel (fichier `.exe`).
+ Lancez Zadig. Acceptez la confirmation Administrateur si Windows la demande.

=== Étapes dans Zadig
<etapes-dans-zadig>

+ Menu #strong[Options] → cochez #strong[List All Devices]. Sans cette case, la MT4 peut rester invisible.
+ Ouvrez la liste déroulante. La MT4 apparaît souvent comme #strong[Unknown Device] — #strong[ne vous fiez pas] au libellé seul.
+ Regardez la zone #strong[USB ID] : choisissez la ligne dont les codes sont #strong[`086A`] (fabricant Emagic) et #strong[`0003`] (produit MT4).
  - Le texte `MI_02` n’apparaît #strong[pas] toujours dans le nom.
  - Si un troisième nombre est affiché (souvent `02`), c’est l’interface USB composite ciblée par le Bridge (#strong[MI_02], `USB\VID_086A&PID_0003&MI_02`).
  - #strong[Ne choisissez pas] une autre ligne (souris, clavier, hub).
+ (Recommandé) Cochez #strong[Edit], remplacez le nom générique par #strong[`MT4`], puis validez.
+ À droite de la flèche verte, sélectionnez #strong[WinUSB] (pas libusb-win32 ni libusbK).
+ Cliquez #strong[Install Driver] ou #strong[Replace Driver].
+ Attendez le message de succès, puis fermez Zadig.

#shot-todo[
  #strong[Capture à ajouter plus tard.] Zadig avec #strong[List All Devices] coché, USB ID `086A` / `0003` choisi, et WinUSB comme pilote de remplacement.
]

=== Ensuite
<zadig-ensuite>

+ Relancez l’installateur du Bridge s’il avait annulé.
+ Lancez #strong[Unitor Win64 Bridge].
+ Vérifiez que votre DAW propose bien les ports `MT4 In` / `MT4 Out`.

Si plusieurs lignes affichent `086A` / `0003`, arrêtez-vous : une seule interface doit être associée (celle avec le numéro `02` / #strong[MI_02] s’il est visible).

== Aucun port visible
<aucun-port-visible>

+ Bridge lancé.
+ MT4 branchée.
+ Windows MIDI Services disponible.
+ Rescan MIDI dans le DAW.
+ Au besoin, #strong[Unitor Win64 Companion] → #strong[Restart Bridge Session], puis rescan.

== Pas de réponse SysEx
<pas-de-reponse-sysex>

Envoyez d’abord des notes ou des contrôleurs pour le #strong[Computer Mode], puis réessayez le SysEx.

= Rétablir le MIDI quand il est coincé
<retablir-le-midi-quand-il-est-coince>

Commencez par #strong[Unitor Win64 Companion] dans le menu Démarrer, ou cliquez son icône près de l’horloge. Fermer la fenêtre la masque près de l’horloge ; clic droit sur l’icône → #strong[Exit] pour quitter.

La fenêtre est en anglais. Elle affiche notamment :

- #strong[Bridge session:] OK / Failed / Incomplete
- #strong[Windows MIDI Services:] OK / Not responding / Unknown
- #strong[MT4 USB:] connected / not seen / unknown
- #strong[MIDI ports present:] avec les lignes Inputs et Outputs
- une ligne #strong[Companion:] pour l’activité en cours
- la case #strong[Start with Windows]
- les boutons #strong[Restart Bridge Session] et #strong[Repair Windows MIDI Service]

#shot-todo[
  #strong[Capture à ajouter plus tard.] Fenêtre Unitor Win64 Companion, et l’icône près de l’horloge.
]

Rétablissez #strong[sans] PowerShell et #strong[sans] terminal Administrateur :

+ Fermez le DAW (et les autres apps MIDI) si vous allez réparer Windows MIDI.
+ Ouvrez #strong[Unitor Win64 Companion].
+ Utilisez #strong[Restart Bridge Session] pour arrêter le Bridge, puis lancer #strong[une] session Windows MIDI Services.
+ Si Windows MIDI est coincé, utilisez #strong[Repair Windows MIDI Service]. Windows peut demander une autorisation. Si vous refusez, la réparation ne part pas.
+ Si le Companion indique #strong[MT4 USB: not seen], débranchez et rebranchez la MT4, puis faites un rescan MIDI. Tant que le Bridge tourne, le Companion traite l’USB comme connecté. Si vous avez débranché la MT4 pendant que le Bridge tournait encore, utilisez #strong[Restart Bridge Session].

#strong[Dernier recours :] redémarrez le PC seulement si le Companion n’y arrive pas. Après connexion, ouvrez #strong[Unitor Win64 Companion] et utilisez #strong[Restart Bridge Session] ou #strong[Repair Windows MIDI Service] si besoin.

= Débrancher et rebrancher la MT4
<debrancher-et-rebrancher-la-mt4>

+ Débranchez : les ports de cette interface disparaissent.
+ Rebranchez : le Bridge recrée les ports.
+ Au besoin, rescan MIDI, ou #strong[Unitor Win64 Companion] → #strong[Restart Bridge Session], puis rescan.
+ Quand le câble manque, le Companion affiche : « Unplug the MT4 USB cable, plug it back in, then use Restart Bridge Session and rescan MIDI in your DAW. »

Un redémarrage Windows #strong[n’est pas] le correctif d’un simple débranchement.

= Savoir ce qui marche et ce qui ne marche pas
<savoir-ce-qui-marche-et-ce-qui-ne-marche-pas>

#figure(
  table(
    columns: (1fr, 1fr),
    table.header([Cette édition fait], [Cette édition ne fait pas]),
    [Installation #strong[sans] virtualMIDI], [Succès WinUSB « installateur seul » sur tout PC propre],
    [WinUSB via l’installateur, sinon Zadig guidé], [Redistribuer virtualMIDI],
    [2 entrées / 4 sorties `MT4 In` / `MT4 Out`], [Certificat Authenticode / SmartScreen silencieux],
    [Notes, contrôleurs, horloge / transport, MTC, SysEx], [Promettre Windows 10 sur cette édition],
    [Démarrage automatique sans Admin quotidien], [Patch mode, LTC/VITC, Fast Mode / AMT, cascade Emagic],
    [Débranchement / rebranchement avec rescan], [AMT8 ou Unitor8 mk2 présentés comme pris en charge dès aujourd’hui],
    [Nommage pour une deuxième MT4], [Pilote MIDI noyau custom],
  ),
  kind: table,
)

Notes licence pour les contributeurs : #link("https://github.com/tensquaresoftware/unitor-win64-bridge/blob/main/docs/dev/license-and-backends.md")[license-and-backends.md].

= Utiliser deux interfaces MT4
<utiliser-deux-interfaces-mt4>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Interface], [Noms de ports]),
    [#strong[Première]], [`MT4 In N` / `MT4 Out N`],
    [#strong[Deuxième et suivantes]], [`MT4 #2 In N` / `MT4 #2 Out N`, etc.],
  ),
  kind: table,
)

Ce guide décrit surtout l’usage quotidien d’#strong[une] seule MT4. Les noms de ports pour une deuxième unité existent, mais le développeur n’a pas tout validé en labo avec deux MT4 branchées en même temps. Comptez d’abord sur #strong[une] interface.

= Lexique
<lexique>

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([Terme], [Nom complet], [Sens simple]),
    [#strong[MT4]], [Emagic MT4], [Interface MIDI à quatre ports ciblée par cette version],
    [#strong[Bridge]], [Unitor Win64 Bridge], [Programme Windows qui relie la MT4 à votre DAW],
    [#strong[Companion]], [Unitor Win64 Companion], [Fenêtre d’état et de rétablissement, édition Windows 11],
    [#strong[DAW]], [Station de travail audio], [Votre logiciel de musique habituel],
    [#strong[Windows MIDI Services]], [Pile MIDI Microsoft sous Windows 11], [Crée les ports sans installer virtualMIDI],
    [#strong[WinUSB]], [Pilote USB Windows], [Comment Windows parle à la MT4 une fois associée],
    [#strong[Zadig]], [Outil d’association tiers], [Utilisé quand l’installateur ne peut pas associer WinUSB],
    [#strong[SmartScreen]], [Microsoft Defender SmartScreen], [Avertissement Windows — #strong[Exécuter quand même] seulement pour les Releases de ce projet],
    [#strong[Trusted catalog]], [Catalogue de confiance Windows], [Absent ici — Zadig guidé est le contournement hobby],
    [#strong[SysEx]], [System Exclusive], [Messages MIDI pour les sauvegardes / éditeurs de sons],
    [#strong[Computer Mode]], [Comportement Emagic MT4], [État « prêt pour l’ordinateur » — MIDI ordinaire avant le SysEx],
    [#strong[Démarrage automatique]], [Auto-Start], [Le Bridge se lance avec votre session Windows],
    [#strong[virtualMIDI]], [Pilote Tobias Erichsen], [Uniquement pour l’édition Windows 10],
    [#strong[MI_02]], [Interface USB n° 02], [Dans Zadig : #box[#strong[`086A` / `0003`]]],
  ),
  kind: table,
)
