<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="src/main/frontend/src/assets/logo.png">
    <img src="src/main/frontend/src/assets/logo-dark.png" alt="Bridge" height="56">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/ielammari/bridge/actions/workflows/ci.yml"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/ielammari/bridge/ci.yml?branch=master&label=build&labelColor=161b36&style=flat-square"></a>
  <a href="pom.xml"><img alt="Version" src="https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fraw.githubusercontent.com%2Fielammari%2Fbridge%2Fmaster%2Fpom.xml&query=%2F*%5Blocal-name()%3D'project'%5D%2F*%5Blocal-name()%3D'version'%5D&label=version&color=835d1b&labelColor=161b36&style=flat-square"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/github/license/ielammari/bridge?color=835d1b&labelColor=161b36&style=flat-square"></a>
  <img alt="Java 21" src="https://img.shields.io/badge/Java-21-303688?logo=openjdk&logoColor=white&labelColor=161b36&style=flat-square">
  <img alt="Spring Boot 4.1" src="https://img.shields.io/badge/Spring_Boot-4.1-303688?logo=springboot&logoColor=white&labelColor=161b36&style=flat-square">
  <img alt="React 19" src="https://img.shields.io/badge/React-19-303688?logo=react&logoColor=white&labelColor=161b36&style=flat-square">
</p>

<p align="center">
  A recruitment web application.<br>
  <a href="docs/README.fr.md">Lire en français</a>
</p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/hero-light.webp">
  <img src="docs/images/hero-dark.webp" alt="Eight screens of Bridge">
</picture>

&nbsp;

Bridge is a hiring platform built as a complete web application, for use by a single company or a group of companies. Job offers are posted and people apply to them, while staff follow each application step by step until they decide whether to hire.

It was built as a demonstration that runs on your own computer and starts with example data, so every part can be tried without creating anything first.

## Contents

- [**A walk through Bridge**](#a-walk-through-bridge)
  - [A position opens](#a-position-opens)
  - [Anyone can look](#anyone-can-look)
  - [Becoming a candidate](#becoming-a-candidate)
  - [Applying](#applying)
  - [The first reading](#the-first-reading)
  - [The technical exam](#the-technical-exam)
  - [The final interview](#the-final-interview)
  - [The decision](#the-decision)
  - [Along the way](#along-the-way)
- [**Running the app**](#running-the-app)
- [**How it works**](#how-it-works)
  - [Architecture](#architecture)
  - [API](#api)
  - [Configuration](#configuration)
  - [Google sign-in](#google-sign-in)
  - [The clean production version](#the-clean-production-version)
  - [Tests](#tests)
- [**Contributing**](#contributing)
- [**License**](#license)

## A walk through Bridge

This walk follows one job application from the day a position opens to the final decision, introducing each of the four kinds of people who take part as they first appear.

Bridge's screens are in French, so each screen name below is followed by its meaning.

### A position opens

It starts with a **recruiter**, the person at the company who hires, called *RH* in Bridge after the French for HR (human resources).

The recruiter writes a **job offer**, which holds:

- the title, the company and where the job is
- the type of contract, and whether the job can be done remotely
- the salary range and the minimum level of education
- the profile they want, built from a shared list of programming languages, tools, spoken languages, years of experience, certifications and personal qualities
- whether its interviews can be recorded before their booked hour (by default, they cannot)

Bridge calls each item on that shared list a **trait**, and the recruiter marks each one they pick as required or as a plus.

An offer stays a draft until the recruiter publishes it, and open until they close it.

### Anyone can look

Published offers are public, so a **visitor**, anyone who opens Bridge without an account, can:

- see the home page, with the newest offers and a short explanation of how an application travels
- browse every offer on *Emplois* (jobs), searching by title or company and narrowing to a field such as front-end development or data and AI
- read any offer in full

### Becoming a candidate

To apply, a person creates an account with an email address and a password, or with their Google account, and Bridge then calls them a **candidate** (*Candidat*). Candidates must be at least 18.

A candidate's profile holds:

- their traits, picked from the same list the offers use
- their level of education and the schools they attended
- their CV, as one or more PDF files

Because both sides use the same traits, Bridge can compare them, so *Offres* (offers) shows a candidate the offers they qualify for: those where they hold every required trait and meet the level of education asked, while plus traits never count against them.

- The candidate can switch the list to every published offer, where those out of reach are marked *Incompatible* and opening one shows which traits are missing.
- Any offer can be kept for later on *Enregistrées* (saved).

### Applying

On an offer they qualify for, the candidate presses *Postuler* (apply), chooses a CV and confirms, and the application keeps that CV as it was sent, even if the candidate later replaces it in their profile.

*Mes candidatures* (my applications) shows each application in progress on a five-step line, with a sentence on what happens next.

### The first reading

The application reaches the recruiter who published the offer on *Candidatures* (applications), where each recruiter sees only their own offers and the applications those offers received.

Opening a new application marks it as under review, and the candidate sees the change. The recruiter reads the profile and the CV, writes a comment, and makes the first decision, the **preselection**: turn the application down, or send it on to a technical exam.

### The technical exam

The exam is led by a **technical expert** (*Expert*): someone from the company's technical side, such as an engineer, who checks that the candidate has the skills the offer asks for.

To book it, the recruiter:

1. chooses the expert, seeing how busy each one is that week
2. picks a date and an hour in that expert's schedule, from one day's hours or from the expert's month calendar

The candidate and the expert are both told, and each expert sees only the exams handed to them, along with the candidate's CV.

The exam takes place outside Bridge, after which the expert records, on *Évaluations* (evaluations):

- a score for each trait the offer named, from zero to five stars in half steps (required traits must be scored, plus traits may be)
- a comment
- a decision: the candidate moves on to the final interview, or the application is turned down

### The final interview

The last meeting is between the candidate and the recruiter, booked the same way in the recruiter's own schedule and also held outside Bridge. Afterwards, the recruiter records:

- the salary the candidate expects and when they could start
- the contract discussed and their notice period
- how flexible their hours are and what they expect about remote work
- how well they would fit in the team

This record is kept whatever the outcome.

### The decision

The recruiter closes the process with a refusal or a hire, and for a hire also records the terms: the salary agreed, the start date, the contract, the trial period, whether the position is executive, and the benefits.

Either way, the candidate is told and the application is never deleted: it moves to *Historique* (history), where the candidate can still read how it ended.

- After a refusal, the candidate may apply to the same offer again.
- After a hire, the person joins one register that all recruiters share.

### Along the way

Each step sends a notice to the people it concerns: a new application to the recruiter, a booked interview to the candidate and the expert, the outcome to the candidate. Notices arrive in Bridge, on the *Messages* tab, and each one opens the page it is about. Some can be turned off in *Paramètres* (settings), but not those announcing a decision or an interview someone must attend.

Recruiters and experts each have a *Calendrier* (calendar), a month view where each day is colored by how busy it is, and a recruiter's calendar has two sides: the interviews they lead and the exams they arranged for experts.

A few more details:

- Recruiters create the accounts of new recruiters and experts.
- Before using Bridge, a new recruiter or expert chooses their own password, and a candidate who joined with Google adds the details Google doesn't provide.
- Recruiters set the hours of the day when interviews can be booked.
- A recruiter can hand an exam to another expert, and the first expert is told.

## Running the app

Bridge runs on your own computer with JDK 21 and Docker, and a single script starts it with the example data. [docs/RUNNING.md](docs/RUNNING.md) covers starting it from a terminal or an IDE, stopping it and starting over, and the example accounts to sign in with.

## How it works

[docs/HOW-IT-WORKS.md](docs/HOW-IT-WORKS.md) describes the rules Bridge enforces: the statuses an application and an offer move through, the notices each step sends, and who may read what. The sections below cover how it is built, configured, deployed and tested.

### Architecture

| Layer | Stack |
| --- | --- |
| Backend | Java 21, &nbsp;Spring Boot 4.1, &nbsp;Spring Security with JWT (HS256, 24 hours), &nbsp;Spring Data JPA |
| Database | PostgreSQL 16, &nbsp;schema owned by Flyway, &nbsp;Hibernate in validate mode |
| Frontend | React 19 &nbsp;and &nbsp;Vite, &nbsp;plain JavaScript, &nbsp;built into the jar |
| Build | One Maven module; &nbsp;one jar serves the interface and the API from the same origin |

```
bridge/
├── docker-compose.yml          PostgreSQL for the demo and the clean version
├── docker-compose.prod.yml     the clean version as containers
├── Dockerfile
├── docs/                       the guides this page links to
├── schema.sql                  the current schema in one file, for reading
├── scripts/                    start, development, reset and schema scripts
└── src/main/
    ├── java/io/github/ielammari/bridge/
    │   ├── controller/         thin REST controllers under /api/v1
    │   ├── service/            the business rules
    │   ├── repository/         Spring Data JPA
    │   ├── model/              entities and enums
    │   ├── dto/, mapper/       the API boundary, mapped by hand
    │   ├── security/           tokens, Google verification, the account setup guard
    │   ├── config/             security chain, SPA routing, startup tasks
    │   └── exception/          one error shape
    ├── resources/
    │   ├── db/migration/       the demo database, migration by migration
    │   ├── db/prod/            the clean database: schema and reference data
    │   └── demo/cv.pdf         the CV every demo application carries
    ├── prod/                   makes prod the default profile of the prod build
    └── frontend/src/
        ├── pages/              one folder per screen
        ├── components/         shared components
        ├── api/                one module per resource, one client
        ├── hooks/, context/    session, notifications, theme, toasts
        └── styles/             the design tokens
```
&nbsp;
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/images/architecture-dark.svg">
    <img src="docs/images/architecture.svg" alt="A request goes from the React browser app through the security chain, the account setup guard and a controller to a service. The service reads and writes CV files, and PostgreSQL through a repository, then returns its result to the controller, which answers the browser in JSON, or in PDF for a CV. An exception from the guard, the controller or the service goes to the error handler, which answers with a code and a message. The security chain itself answers 401 or 403 to a request without a valid token or the right role." width="860">
  </picture>
</p>
&nbsp;

Paths outside `/api` fall back to the interface, so its pages survive a refresh.

### API

Bridge exposes a REST API in JSON under `/api/v1`, signed in with a token. [docs/API.md](docs/API.md) shows how to get the token and send it, the shape of an error, and where every endpoint is listed while the demo runs.

### Configuration

Every setting has a default, and each one can be changed through an environment variable or the `.env` file. [docs/CONFIGURATION.md](docs/CONFIGURATION.md) lists them with their defaults.

### Google sign-in

Candidates can also sign in with their Google account, once Bridge has a Google client ID. [docs/GOOGLE-SIGN-IN.md](docs/GOOGLE-SIGN-IN.md) walks through getting one from the Google Cloud console.

### The clean production version

The same application without the example data, on its own database, with a single recruiter taken from the environment. [docs/PRODUCTION.md](docs/PRODUCTION.md) shows how to try it beside the demo and how to deploy it on a server, as containers or as a jar.

### Tests

```bash
./mvnw test
```

The suite checks the business rules on a database it starts in Docker, so Docker must be running.

## Contributing

Issues and pull requests are welcome; for anything larger than a fix, please open an issue first.

- The interface is only in French for now.
- A schema change is written twice, as the next migration in `db/migration` and in `db/prod`. `scripts/schema.sh` (`schema.cmd` on Windows) then regenerates `schema.sql`, and refuses while the two build different schemas.

## License

Bridge is released under the terms in [LICENSE](LICENSE).
