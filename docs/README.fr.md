<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../src/main/frontend/src/assets/logo.png">
    <img src="../src/main/frontend/src/assets/logo-dark.png" alt="Bridge" height="56">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/ielammari/bridge/actions/workflows/ci.yml"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/ielammari/bridge/ci.yml?branch=master&label=build&labelColor=161b36&style=flat-square"></a>
  <a href="../pom.xml"><img alt="Version" src="https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fraw.githubusercontent.com%2Fielammari%2Fbridge%2Fmaster%2Fpom.xml&query=%2F*%5Blocal-name()%3D'project'%5D%2F*%5Blocal-name()%3D'version'%5D&label=version&color=835d1b&labelColor=161b36&style=flat-square"></a>
  <a href="../LICENSE"><img alt="Licence" src="https://img.shields.io/github/license/ielammari/bridge?color=835d1b&labelColor=161b36&style=flat-square"></a>
  <img alt="Java 21" src="https://img.shields.io/badge/Java-21-303688?logo=openjdk&logoColor=white&labelColor=161b36&style=flat-square">
  <img alt="Spring Boot 4.1" src="https://img.shields.io/badge/Spring_Boot-4.1-303688?logo=springboot&logoColor=white&labelColor=161b36&style=flat-square">
  <img alt="React 19" src="https://img.shields.io/badge/React-19-303688?logo=react&logoColor=white&labelColor=161b36&style=flat-square">
</p>

<p align="center">
  Une application web de recrutement.<br>
  <a href="../README.md">Read in English</a>
</p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/hero-light.webp">
  <img src="images/hero-dark.webp" alt="Huit écrans de Bridge">
</picture>

&nbsp;

Bridge est une application web de recrutement complète, conçue pour une ou plusieurs entreprises. Des offres d'emploi y sont publiées, des personnes y postulent, et l'équipe suit chaque candidature pas à pas jusqu'à la décision d'embaucher ou non.

Il s'agit d'une démonstration qui tourne sur votre propre ordinateur et démarre avec des données d'exemple : tout peut s'essayer sans rien créer au préalable.

Cette page est l'édition française ; les guides vers lesquels elle renvoie sont en anglais.

## Sommaire

- [**Une visite de Bridge**](#une-visite-de-bridge)
  - [Un poste s'ouvre](#un-poste-souvre)
  - [Ouvert à tous](#ouvert-à-tous)
  - [Devenir candidat](#devenir-candidat)
  - [Postuler](#postuler)
  - [La première lecture](#la-première-lecture)
  - [L'examen technique](#lexamen-technique)
  - [L'entretien final](#lentretien-final)
  - [La décision](#la-décision)
  - [Tout au long du parcours](#tout-au-long-du-parcours)
- [**Lancer l'application**](#lancer-lapplication)
- [**Fonctionnement**](#fonctionnement)
  - [Architecture](#architecture)
  - [API](#api)
  - [Configuration](#configuration)
  - [Connexion avec Google](#connexion-avec-google)
  - [La version de production vierge](#la-version-de-production-vierge)
  - [Tests](#tests)
- [**Contribuer**](#contribuer)
- [**Licence**](#licence)

## Une visite de Bridge

Cette visite suit une candidature depuis l'ouverture d'un poste jusqu'à la décision finale, et présente chacun des quatre types de personnes qui y prennent part au moment où ils entrent en scène.

### Un poste s'ouvre

Tout commence avec un **recruteur**, la personne de l'entreprise chargée d'embaucher, que Bridge appelle *RH*.

Le recruteur rédige une **offre d'emploi**, qui précise :

- l'intitulé du poste, l'entreprise et le lieu
- le type de contrat, et si le poste se prête au télétravail
- la fourchette de salaire et le niveau d'études minimum
- le profil recherché, composé à partir d'une liste commune de langages de programmation, d'outils, de langues, d'années d'expérience, de certifications et de qualités personnelles
- si ses entretiens peuvent être saisis avant l'heure prévue (par défaut, ils ne le peuvent pas)

Bridge appelle **trait** chaque élément de cette liste commune, et le recruteur marque chaque trait retenu comme obligatoire ou comme un atout.

Une offre reste un brouillon tant que le recruteur ne l'a pas publiée, puis reste ouverte jusqu'à ce qu'il la clôture.

### Ouvert à tous

Les offres publiées sont publiques. Un **visiteur**, c'est-à-dire toute personne qui ouvre Bridge sans compte, peut donc :

- consulter la page d'accueil, avec les offres les plus récentes et une courte explication du parcours d'une candidature
- parcourir toutes les offres dans *Emplois*, en cherchant par intitulé ou par entreprise, et en filtrant par domaine, comme le développement front end ou les données et l'intelligence artificielle
- lire n'importe quelle offre en entier

### Devenir candidat

Pour postuler, il faut créer un compte avec une adresse e-mail et un mot de passe, ou avec son compte Google ; Bridge parle alors de **candidat**. Il faut avoir au moins 18 ans.

Le profil d'un candidat réunit :

- ses traits, choisis dans la même liste que celle des offres
- son niveau d'études et les établissements fréquentés
- son CV, sous la forme d'un ou plusieurs fichiers PDF

Comme offres et profils reposent sur les mêmes traits, Bridge peut les comparer. La page *Offres* montre donc au candidat les offres auxquelles il correspond : celles dont il possède tous les traits obligatoires et dont il atteint le niveau d'études, les atouts ne jouant jamais contre lui.

- Le candidat peut afficher toutes les offres publiées : celles hors de sa portée portent la mention *Incompatible*, et leur page indique les traits qui lui manquent.
- Toute offre peut être mise de côté dans *Enregistrées*.

### Postuler

Sur une offre qui lui correspond, le candidat clique sur *Postuler*, choisit un CV et confirme. La candidature garde ce CV tel qu'il a été envoyé, même si le candidat le remplace plus tard dans son profil.

*Mes candidatures* affiche chaque candidature en cours sur une frise de cinq étapes, avec une phrase sur ce qui vient ensuite.

### La première lecture

La candidature arrive dans *Candidatures*, chez le recruteur qui a publié l'offre. Chaque recruteur n'y voit que ses propres offres et les candidatures qu'elles ont reçues.

Dès que le recruteur ouvre une nouvelle candidature, elle passe *En revue*, et le candidat le voit. Le recruteur lit le profil et le CV, rédige un commentaire et prend la première décision, la **présélection** : écarter la candidature, ou l'envoyer vers un examen technique.

### L'examen technique

L'examen est mené par un **expert technique** (*Expert*) : une personne du côté technique de l'entreprise, un ingénieur par exemple, qui vérifie que le candidat a les compétences demandées par l'offre.

Pour le planifier, le recruteur :

1. choisit l'expert, en voyant la charge de chacun sur la semaine
2. choisit une date et une heure dans l'agenda de cet expert, parmi les heures d'une journée ou dans son calendrier du mois

Le candidat et l'expert sont prévenus. Chaque expert ne voit que les examens qui lui sont confiés, avec le CV du candidat.

L'examen a lieu hors de Bridge. L'expert saisit ensuite, dans *Évaluations* :

- une note pour chaque trait cité par l'offre, de zéro à cinq étoiles par demi-étoile (les traits obligatoires doivent être notés, les atouts peuvent l'être)
- un commentaire
- une décision : le candidat passe à l'entretien final, ou la candidature est refusée

### L'entretien final

La dernière rencontre réunit le candidat et le recruteur. Elle se planifie de la même façon, cette fois dans l'agenda du recruteur, et se tient elle aussi hors de Bridge. Le recruteur consigne ensuite :

- le salaire attendu par le candidat et sa date de disponibilité
- le contrat envisagé et son préavis
- la souplesse de ses horaires et ses attentes en matière de télétravail
- son adéquation avec l'équipe

Ce compte rendu est conservé, quelle que soit l'issue.

### La décision

Le recruteur clôt le processus par un refus ou par une embauche. Pour une embauche, il en consigne aussi les conditions : le salaire convenu, la date de prise de poste, le contrat, la période d'essai, le statut cadre ou non, et les avantages.

Dans les deux cas, le candidat est prévenu, et la candidature n'est jamais supprimée : elle rejoint *Historique*, où le candidat peut toujours lire comment elle s'est conclue.

- Après un refus, le candidat peut postuler de nouveau à la même offre.
- Après une embauche, la personne entre dans un registre unique, commun à tous les recruteurs.

### Tout au long du parcours

Chaque étape envoie un avis aux personnes qu'elle concerne : une nouvelle candidature au recruteur, un entretien planifié au candidat et à l'expert, l'issue au candidat. Les avis arrivent dans Bridge, sous l'onglet *Messages*, et chacun ouvre la page dont il parle. Certains peuvent être désactivés dans *Paramètres*, mais pas ceux qui annoncent une décision ou un entretien auquel quelqu'un doit assister.

Recruteurs et experts ont chacun un *Calendrier*, une vue du mois où chaque jour prend une couleur selon sa charge. Celui d'un recruteur a deux faces : *Mes entretiens*, ceux qu'il mène, et *Examens planifiés*, ceux qu'il a organisés pour les experts.

Enfin :

- Les recruteurs créent les comptes des nouveaux recruteurs et experts.
- Avant d'utiliser Bridge, un nouveau recruteur ou expert choisit son propre mot de passe, et un candidat inscrit avec Google complète les informations que Google ne fournit pas.
- Les recruteurs fixent la plage horaire de la journée dans laquelle les entretiens peuvent être planifiés.
- Un recruteur peut confier un examen à un autre expert, et le premier en est informé.

## Lancer l'application

Bridge tourne sur votre propre ordinateur avec le JDK 21 et Docker, et un seul script le démarre avec les données d'exemple. [RUNNING.md](RUNNING.md) explique comment le lancer depuis un terminal ou un IDE, l'arrêter, repartir de zéro, et liste les comptes d'exemple pour se connecter.

## Fonctionnement

[HOW-IT-WORKS.md](HOW-IT-WORKS.md) décrit les règles que Bridge fait respecter : les statuts que traversent une candidature et une offre, les avis envoyés à chaque étape, et qui peut lire quoi. Les sections suivantes expliquent comment l'application est construite, configurée, déployée et testée.

### Architecture

| Couche | Technologies |
| --- | --- |
| Backend | Java 21, &nbsp;Spring Boot 4.1, &nbsp;Spring Security avec JWT (HS256, 24 heures), &nbsp;Spring Data JPA |
| Base de données | PostgreSQL 16, &nbsp;schéma géré par Flyway, &nbsp;Hibernate en mode validate |
| Frontend | React 19 &nbsp;et &nbsp;Vite, &nbsp;JavaScript sans TypeScript, &nbsp;intégré au jar |
| Build | Un seul module Maven ; &nbsp;un seul jar sert l'interface et l'API depuis la même origine |

```
bridge/
├── docker-compose.yml          PostgreSQL pour la démo et la version vierge
├── docker-compose.prod.yml     la version vierge en conteneurs
├── Dockerfile
├── docs/                       les guides vers lesquels renvoie cette page
├── schema.sql                  le schéma actuel en un seul fichier, à lire
├── scripts/                    démarrage, développement, réinitialisation et schéma
└── src/main/
    ├── java/io/github/ielammari/bridge/
    │   ├── controller/         contrôleurs REST minces sous /api/v1
    │   ├── service/            les règles métier
    │   ├── repository/         Spring Data JPA
    │   ├── model/              entités et énumérations
    │   ├── dto/, mapper/       la frontière de l'API, convertie à la main
    │   ├── security/           jetons, vérification Google, garde de configuration du compte
    │   ├── config/             chaîne de sécurité, routage SPA, tâches de démarrage
    │   └── exception/          une seule forme d'erreur
    ├── resources/
    │   ├── db/migration/       la base de démo, migration par migration
    │   ├── db/prod/            la base vierge : schéma et données de référence
    │   └── demo/cv.pdf         le CV que porte chaque candidature de démo
    ├── prod/                   fait de prod le profil par défaut du build prod
    └── frontend/src/
        ├── pages/              un dossier par écran
        ├── components/         composants partagés
        ├── api/                un module par ressource, un seul client
        ├── hooks/, context/    session, notifications, thème, toasts
        └── styles/             les design tokens
```
&nbsp;
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="images/architecture-dark.svg">
    <img src="images/architecture.svg" alt="Une requête part de l'application React dans le navigateur, traverse la chaîne de sécurité, la garde de configuration du compte et un contrôleur, et atteint un service. Le service lit et écrit les fichiers CV, et PostgreSQL au travers d'un repository, puis rend son résultat au contrôleur, qui répond au navigateur en JSON, ou en PDF pour un CV. Une exception levée par la garde, le contrôleur ou le service part vers le gestionnaire d'erreurs, qui répond par un code et un message. La chaîne de sécurité répond elle-même 401 ou 403 à une requête sans jeton valide ou sans le bon rôle." width="860">
  </picture>
</p>
&nbsp;

Toute adresse hors de `/api` est confiée à l'interface : une page actualisée s'affiche donc toujours.

### API

Bridge expose une API REST en JSON sous `/api/v1`, accessible avec un jeton obtenu à la connexion. [API.md](API.md) montre comment obtenir ce jeton et l'envoyer, la forme d'une erreur, et où tous les points d'accès sont listés pendant que la démo tourne.

### Configuration

Chaque réglage a une valeur par défaut, que l'on peut changer par une variable d'environnement ou dans le fichier `.env`. [CONFIGURATION.md](CONFIGURATION.md) les liste avec leurs valeurs par défaut.

### Connexion avec Google

Les candidats peuvent aussi se connecter avec leur compte Google, dès que Bridge dispose d'un identifiant client Google. [GOOGLE-SIGN-IN.md](GOOGLE-SIGN-IN.md) explique comment l'obtenir dans la console Google Cloud.

### La version de production vierge

La même application, sans les données d'exemple, sur sa propre base, avec un seul recruteur défini par l'environnement. [PRODUCTION.md](PRODUCTION.md) montre comment l'essayer à côté de la démo et comment la déployer sur un serveur, en conteneurs ou sous forme de jar.

### Tests

```bash
./mvnw test
```

La suite vérifie les règles métier sur une base qu'elle démarre elle-même dans Docker : Docker doit donc être lancé.

## Contribuer

Les tickets et les pull requests sont les bienvenus ; pour tout ce qui dépasse une simple correction, merci d'ouvrir d'abord un ticket.

- L'interface n'existe pour l'instant qu'en français.
- Une modification du schéma s'écrit deux fois : comme prochaine migration dans `db/migration` et dans `db/prod`. `scripts/schema.sh` (`schema.cmd` sous Windows) régénère ensuite `schema.sql`, et refuse tant que les deux chaînes produisent des schémas différents.

## Licence

Bridge est distribué selon les termes du fichier [LICENSE](../LICENSE).
