// Converted from the Markdown Windows 10 French guide — keep in sync with win10-en.typ.
#import "theme.typ": callout, shot-todo

= Avant de commencer
<avant-de-commencer>

#strong[Unitor Win64 Bridge] permet d’utiliser une interface MIDI #strong[Emagic MT4] sous #strong[Windows 64 bits]. Après le rachat d’Emagic par Apple en juillet 2002, aucun pilote officiel n’existe pour un Windows moderne 64 bits. Le dernier pilote Windows d’Emagic ne prenait en charge que les systèmes #strong[32 bits] (Windows 98 / 2000 / XP).

Ce projet source-available (Ten Square Software) est un effort #strong[hobby] communautaire : sources publiques sur GitHub, #strong[pas] de certificat de signature payant, et #strong[pas] de promesse que l’installation seule réussit toujours sur un PC tout neuf.

#callout[
  #strong[Langue de l’installeur] — L’assistant d’installation s’affiche en #strong[anglais]. Les libellés cités ci-dessous reprennent exactement le texte à l’écran. Cette édition Windows 10 #strong[ne livre pas] Unitor Win64 Companion. Édition anglaise : #emph[Unitor Win64 Bridge — Windows 10 User Guide] (PDF).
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
    [#strong[Ce guide]], [#strong[Windows 10]], [#strong[virtualMIDI] (Tobias Erichsen) — à installer soi-même], [Plus technique],
    [Autre guide], [#strong[Windows 11]], [#strong[Windows MIDI Services] (intégré)], [Relativement simple],
  ),
  kind: table,
)

Ce guide s’adresse à ceux qui restent sous Windows 10 (ou qui choisissent volontairement virtualMIDI). Ce n’est #strong[pas] l’édition la plus simple : sous Windows 11, préférez #strong[Windows MIDI Services] si vous le pouvez.

virtualMIDI #strong[n’est jamais] redistribué avec le Bridge. Vous le téléchargez et l’installez vous-même.

PC sous Windows 11 ? Ouvrez le #emph[Guide utilisateur Windows 11] (PDF). La page de choix reste `docs/user/README.md` dans le dépôt.

= Vérifier les prérequis
<verifier-les-prerequis>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Besoin], [Détail]),
    [#strong[Ordinateur]], [#strong[Windows 10], #strong[64 bits] (cette édition tourne aussi sous Windows 11 si vous choisissez l’installateur virtualMIDI)],
    [#strong[Matériel]], [Une interface MIDI #strong[Emagic MT4]],
    [#strong[Pilote MIDI tiers]], [#strong[virtualMIDI], installé #strong[par vous]],
  ),
  kind: table,
)

== Logiciels utiles ensuite
<logiciels-utiles-ensuite>

Pour les essais du quotidien, ouvrez #strong[votre logiciel de musique habituel] (votre DAW) — par exemple Ableton Live, Cubase, Reaper, Bitwig. Tout éditeur capable d’envoyer et recevoir des notes MIDI, des CC ou des messages SysEx convient pour un premier essai.

= Installer virtualMIDI
<installer-virtualmidi>

Dans cette édition Windows 10, le Bridge parle au DAW via #strong[virtualMIDI]. Installez-le depuis le site de Tobias Erichsen #strong[avant] le Bridge, par exemple :

- #link("https://www.tobias-erichsen.de/software/loopmidi.html")[loopMIDI] (le plus courant), ou
- #link("https://www.tobias-erichsen.de/software/rtpmidi.html")[rtpMIDI]

Vérifiez ensuite la présence du fichier `teVirtualMIDI.dll` dans `C:\Windows\System32\`.

#shot-todo[
  #strong[Capture à ajouter plus tard.] loopMIDI ou rtpMIDI après installation, et l’Explorateur de fichiers montrant `teVirtualMIDI.dll` dans `C:\Windows\System32\`.
]

#strong[Pourquoi installer ce logiciel soi-même ?] virtualMIDI est propriétaire. Ce dépôt #strong[n’a pas] d’autorisation de redistribution et #strong[n’embarquera jamais] la DLL ni le paquet d’installation.

Sans la DLL, l’installateur du Bridge #strong[échoue clairement]. Si votre DAW ne propose ensuite aucun port `MT4 In` / `MT4 Out`, ce n’est #strong[pas] une installation réussie.

= Installer le Bridge
<installer-le-bridge>

Téléchargez l’installateur depuis la page #link("https://github.com/tensquaresoftware/unitor-win64-bridge/releases")[Releases] de ce projet. Le nom ressemble à :

`unitor-win64-bridge-0.1.0-win10-virtualmidi-setup.exe`

+ Branchez la #strong[MT4] avant ou pendant l’installation — l’assistant #strong[ne s’arrête pas] pour vous le demander.
+ Lancez le programme d’installation.
+ Acceptez le dossier sous Program Files, en général : \
  `C:\Program Files\Ten Square Software\Unitor Win64 Bridge\`
+ Autorisez Administrateur #strong[une fois].
+ Attendez un titre clair : #strong[Installation successful]. Si un contrôle a échoué, le titre est #strong[Installation incomplete].

#shot-todo[
  #strong[Capture à ajouter plus tard.] Pages de fin d’installation : #strong[Installation successful], et le cas d’échec #strong[Installation incomplete].
]

Succès = DLL présente + WinUSB OK + démarrage automatique enregistré. Si, après installation, votre DAW ne propose aucun port `MT4 In` / `MT4 Out`, ce n’est #strong[pas] un succès.

#callout[
  #strong[Un seul programme d’installation à la fois.] Les éditions Windows 11 et Windows 10 partagent la #strong[même identité produit Windows]. En installer une #strong[remplace] l’autre sous Program Files et réécrit le démarrage automatique. L’édition Windows 10 retire aussi un Companion Windows 11 éventuellement resté en place.
]

#strong[WinUSB] est déjà dans Windows. Sur un PC neuf, Windows refuse souvent d’associer tout seul la MT4, faute de #strong[catalogue de confiance] (#emph[trusted catalog]) signé. Dans ce cas, suivez #link(<associer-la-mt4-a-winusb>)[Associer la MT4 à WinUSB].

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

Ne désactivez pas SmartScreen globalement. Sur un PC géré, #strong[Exécuter quand même] peut être bloqué — essayez un PC personnel ou demandez à votre admin.

= Utiliser le démarrage automatique
<utiliser-le-demarrage-automatique>

Après l’installation, #strong[Unitor Win64 Bridge] se lance tout seul quand vous ouvrez votre session Windows. Ce n’est #strong[pas] un service Windows pour tous les comptes : c’est un programme lié #strong[à votre compte utilisateur].

Une fois connecté (ou après avoir branché la MT4), Windows devrait proposer les ports #strong[`MT4 In 1`], #strong[`MT4 In 2`], #strong[`MT4 Out 1`] … #strong[`MT4 Out 4`]. Vous pouvez aussi lancer #strong[Unitor Win64 Bridge] depuis le menu Démarrer.

#shot-todo[
  #strong[Capture à ajouter plus tard.] Dossier du menu Démarrer Unitor Win64 Bridge, avec le Bridge et Unregister Auto-Start.
]

Pour #strong[désactiver] le démarrage automatique : dans le menu Démarrer, ouvrez le dossier du Bridge et choisissez #strong[Unregister Auto-Start].

La désinstallation retire le démarrage automatique #strong[seulement] pour l’utilisateur Windows qui désinstalle. Sur un autre compte, connectez-vous et choisissez #strong[Unregister Auto-Start] (ou lancez `Bridge.exe --unregister-auto-start`).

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

Avec #strong[virtualMIDI], un même port peut en général être ouvert par #strong[environ huit applications] en même temps (DAW + éditeur + moniteur MIDI, etc.).

Si un logiciel refuse d’ouvrir un port déjà utilisé, ou affiche « port exclusif » / « device in use » :

+ Ouvrez les #strong[préférences MIDI] (ou #strong[périphériques MIDI]) de #strong[chaque] application concernée.
+ Cherchez une option souvent nommée #strong[Exclusive], #strong[Exclusive Mode], #strong[Mode exclusif] ou #strong[Accès exclusif] sur l’entrée / la sortie `MT4 In` / `MT4 Out`.
+ #strong[Décochez] cette option, validez, puis rouvrez les ports ou redémarrez l’application.

L’emplacement exact dépend du logiciel, mais l’idée est toujours la même : ne pas réserver le port à une seule application.

= Faire un premier essai SysEx
<faire-un-premier-essai-sysex>

+ Bridge en cours ; ports visibles.
+ Envoyez un court message MIDI ordinaire pour le Computer Mode.
+ Dans #strong[votre DAW] ou l’éditeur de votre synthé, sélectionnez les ports et terminez un court échange SysEx (par exemple avec #link("https://github.com/tensquaresoftware/matrix-control")[Matrix-Control], développé par Ten Square Software).

Si vous #strong[débranchez la MT4 au milieu] d’un dump : rebranchez, rescanner le MIDI, relancez le Bridge si besoin, puis recommencez le SysEx. Un redémarrage Windows #strong[n’est pas] le correctif normal.

= Résoudre les problèmes courants
<resoudre-les-problemes-courants>

== virtualMIDI manquant
<virtualmidi-manquant>

Installez loopMIDI ou rtpMIDI, confirmez `teVirtualMIDI.dll`, relancez l’installateur du Bridge. Ce projet #strong[n’embarquera jamais] la DLL de Tobias Erichsen.

== SmartScreen, WinUSB, pas de ports, pas de SysEx
<smartscreen-winusb-pas-de-ports-pas-de-sysex>

+ Avertissement SmartScreen → #strong[Exécuter quand même] uniquement si le fichier vient des Releases de ce projet.
+ Association USB échouée → #link(<associer-la-mt4-a-winusb>)[Associer la MT4 à WinUSB] (Zadig : codes #strong[`086A` / `0003`]).
+ Ports invisibles → actualisez la liste MIDI dans le DAW, vérifiez que le Bridge tourne, confirmez `teVirtualMIDI.dll`.
+ SysEx sans réponse → réveillez d’abord le #strong[Computer Mode] avec du MIDI ordinaire.

Sous Windows 10, si vous êtes à l’aise avec l’ordinateur, vous pouvez aussi vérifier des détails techniques (PowerShell, services Windows). Ce n’est #strong[pas] obligatoire pour la plupart des musiciens.

== Associer la MT4 à WinUSB
<associer-la-mt4-a-winusb>

Quand l’installateur n’a pas pu associer la MT4 à WinUSB (titre #strong[Installation incomplete], fréquent sur un PC neuf faute de #strong[catalogue de confiance]), utilisez #link("https://zadig.akeo.ie/")[Zadig].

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
+ Regardez la zone #strong[USB ID] : choisissez la ligne dont les codes sont #strong[`086A`] et #strong[`0003`].
  - Le texte `MI_02` n’apparaît #strong[pas] toujours dans le nom.
  - Si un troisième nombre est affiché (souvent `02`), c’est l’interface USB composite ciblée par le Bridge (#strong[MI_02]).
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
+ Vérifiez que votre DAW propose bien les ports `MT4 In` / `MT4 Out`, et que `teVirtualMIDI.dll` est toujours présent.

Si plusieurs lignes affichent `086A` / `0003`, arrêtez-vous : une seule interface doit être associée (celle avec le numéro `02` / #strong[MI_02] s’il est visible).

== Ports absents après débranchement / rebranchement
<ports-absents-apres-debranchement-rebranchement>

Attendez, rescanez le MIDI, ou quittez puis relancez le Bridge. Un redémarrage Windows n’est #strong[pas] le correctif normal.

= Débrancher et rebrancher la MT4
<debrancher-et-rebrancher-la-mt4>

+ Débranchez : les ports de cette unité disparaissent.
+ Rebranchez : le Bridge les recrée.
+ Au besoin, rescan MIDI ou relance supervisée du Bridge.

Un redémarrage Windows n’est #strong[pas] le correctif d’un simple débranchement.

= Savoir ce qui marche et ce qui ne marche pas
<savoir-ce-qui-marche-et-ce-qui-ne-marche-pas>

#figure(
  table(
    columns: (1fr, 1fr),
    table.header([Cette édition fait], [Cette édition ne fait pas]),
    [Édition Windows 10 avec virtualMIDI #strong[installé par vous]], [Livrer ou embarquer virtualMIDI],
    [Même enchaînement WinUSB / démarrage automatique / MIDI / SysEx une fois les prérequis OK], [Présenter Windows 10 comme l’édition la plus simple],
    [Nommage pour une deuxième MT4], [WinUSB « installateur seul » sur tout PC neuf],
    [Dépannage technique optionnel (PowerShell, services)], [Certificat Authenticode / SmartScreen silencieux],
    [Débranchement / rebranchement sans reboot obligatoire], [Patch mode, cascade, AMT8 ou Unitor8 mk2 présentés comme pris en charge dès aujourd’hui, pilote noyau],
  ),
  kind: table,
)

Notes licence : #link("https://github.com/tensquaresoftware/unitor-win64-bridge/blob/main/docs/dev/license-and-backends.md")[license-and-backends.md].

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
    [#strong[DAW]], [Station de travail audio], [Votre logiciel de musique habituel],
    [#strong[virtualMIDI]], [Pilote MIDI Tobias Erichsen], [Crée des ports virtuels — #strong[vous] l’installez],
    [#strong[teVirtualMIDI.dll]], [Bibliothèque système virtualMIDI], [Fichier sous `System32` qui prouve que le pilote est installé],
    [#strong[loopMIDI] / #strong[rtpMIDI]], [Applications Tobias Erichsen], [Façons courantes d’obtenir virtualMIDI],
    [#strong[WinUSB]], [Pilote USB Windows], [Comment Windows parle à la MT4 une fois associée],
    [#strong[Zadig]], [Outil d’association tiers], [Utilisé quand l’installateur ne peut pas associer WinUSB],
    [#strong[SmartScreen]], [Microsoft Defender SmartScreen], [Avertissement Windows — #strong[Exécuter quand même] seulement pour les Releases de ce projet],
    [#strong[Trusted catalog]], [Catalogue de confiance Windows], [Absent ici — Zadig guidé est le contournement hobby],
    [#strong[SysEx]], [System Exclusive], [Messages MIDI pour les sauvegardes / éditeurs de sons],
    [#strong[Computer Mode]], [Comportement Emagic MT4], [État « prêt pour l’ordinateur » — MIDI ordinaire avant le SysEx],
    [#strong[Windows MIDI Services]], [Pile MIDI Microsoft sous Windows 11], [Utilisée par l’#strong[autre] édition],
    [#strong[MI_02]], [Interface USB n° 02], [Dans Zadig : #box[#strong[`086A` / `0003`]]],
  ),
  kind: table,
)
