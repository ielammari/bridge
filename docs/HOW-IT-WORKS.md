# How it works

The rules Bridge enforces: the statuses an application and an offer move through, the notices each step sends, and who may read what.

## Statuses

An application always holds one of six statuses. It moves forward when the recruiter opens it and each time an evaluation approves it, and any of the three evaluations (the preselection, the technical exam and the final interview) can end it with a refusal.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="images/statuses-dark.svg">
    <img src="images/statuses.svg" alt="An application moves from NOUVELLE to EN_REVUE, EXAMEN_TECHNIQUE and ENTRETIEN_RH, and ends in EMBAUCHEE or, from any of the last three, REFUSEE." width="860">
  </picture>
</p>

An approval only advances the status, and booking the next interview is a separate step: the exam with a named expert, the final interview with the recruiter. The final decision requires a booked interview.

Offers move from `BROUILLON` (draft) to `PUBLIEE` (published) to `CLOTUREE` (closed), and a closed offer is never republished, though its applicants keep access to it.

## Notifications

| Notice | Sent to | When | Can be silenced |
| --- | --- | --- | --- |
| `APPLICATION_SUBMITTED` | Candidate | They applied | Yes |
| `APPLICATION_RECEIVED` | Recruiter | An application reached one of their offers | Yes |
| `SCHEDULE_NEEDED` | Recruiter | An approval is waiting for its interview | Yes |
| `INTERVIEW_SCHEDULED` | Candidate, expert | An interview was booked | No |
| `EXAM_UNASSIGNED` | Expert | An exam was handed to another expert | No |
| `EXAM_OVERDUE` | Recruiter | An exam is three hours past its hour with nothing recorded | Yes |
| `REJECTED` | Candidate | The application was refused | No |
| `HIRED` | Candidate | They were hired | No |

Notices that name who must attend, or that carry a decision, cannot be silenced.

## Rules and access

Each rule is enforced in a service, and also by a database constraint where one can hold it.

| Rule | Service | Database |
| --- | --- | --- |
| Applying needs every required trait and at least the offer's level of education | `MatchingService`, `ApplicationService` | |
| A CV is attached to every application | `ApplicationService` | `candidature.cv_joint` not null |
| One live application per candidate and offer; a refusal allows another | `ApplicationService` | partial unique index `uq_candidature_candidat_offre_active` |
| Applications are never deleted; refusal is a status | `EvaluationService` | `ck_candidature_statut`, `ON DELETE RESTRICT` |
| One evaluation of each type per application | `EvaluationService` | `uq_evaluation_candidature_type` |
| Scores are half stars on the offer's traits, every required trait scored | `EvaluationService` | `ck_noter_note` (0 to 10) |
| An evaluator holds one interview per hour, and a candidate is never booked twice at once | `AppointmentService` | `uq_rdv_evaluateur_creneau` |
| An interview is recorded once its hour has come, unless the offer waives it | `Timing` | |
| Hiring terms exist only for a hire, once per application | `EvaluationService` | `embauche.id_candidature` unique |
| A salary range runs upward | `OfferService` | `ck_offre_salaire` |
| An account holds a password, a Google identity, or both | `SettingsService` | `ck_utilisateur_identite` |
| Passwords: 12 characters, both cases, a digit, a symbol, no triple repeat, no part of the holder's name or email | `PasswordPolicy` | |
| A recruiter acts only on their own offers | `Ownership` | `offre.id_rh` |

**Who reads what**

| Reader | People | Applications | Offers |
| --- | --- | --- | --- |
| Recruiter | who applied to their offers | the ones their offers received | the ones they published |
| Expert | candidates whose exam they hold or assessed | only those | the ones they worked on |
| Candidate | themselves | their own | published ones, and any they applied to |

Anything outside a reader's scope answers `404`, not `403`, so trying identifiers reveals nothing about what exists, with one exception: every recruiter sees the whole register of hires.
