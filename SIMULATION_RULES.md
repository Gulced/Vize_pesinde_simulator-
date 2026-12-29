# Simulation rules (prototype)
All numbers are fictional. One action per day. Start: energy 80, stress 20, manager 70, performance 50, family 60, friends 60, leave 8; budget and income come from the character.

**Actions.** Prepare a document (its cost and energy); overtime (+180, -15 energy, +8 stress, +3 performance); focus (-10 energy, +7 performance, +2 manager); rest (+20 plus 3 per stamina, -10 stress); family (-30, +5 energy, -8 stress, +8 family plus communication); friends (-40, -10 stress, +8 friends plus communication); early appointment (route fee, 1 leave, +10 stress; manager falls by 8 minus communication a week later).

**File strength** = share of the route's documents still valid, plus event effects (-30 to +20). At the appointment: 85+ approved, 60-84 second appointment in 7 days, below 60 refused. Definitions: `lib/engine/documents.dart`.

**Time.** Every 30 days: income minus expenses, +1 leave (max 20), +60 support if family 75+. Every 10 days: family and friends -3, performance -2. Every 60 days: +80 income (max 5 times) if performance 70+ and manager 60+; a warning (manager -8) if performance under 30. Friends 75+ halve accommodation cost. Time stops for events and appointments.

Events: see DECISION_SYSTEM.md.

## Difficulty (`lib/engine/difficulty.dart`)
The numbers above are the base values; each level overrides or scales them.

| | Relaxed | Balanced | Realistic |
|---|---|---|---|
| Approval / second chance | 75 / 50 | 90 / 65 | 95 / 75 |
| Wait for a first appointment | 60% of route | 100% | 100% |
| Days to second appointment | 10 | 7 | 5 |
| Leave days at the start | 16 | 8 | 8 |
| Starting savings | 100% | 65% | 45% |
| Fees and documents | 80% | 100% | 125% |
| Living costs | 90% | 110% | 140% |
| Document validity | 150% | 100% | 80% |
| Overtime pay | 200 | 150 | 130 |
| Daily event chance / minimum gap | 22% / 4 | 28% / 3 | 36% / 2 |

These are fictional game pressure and predict nothing about real visas.

## Interview (`lib/engine/interview.dart`)
Relaxed asks 2 questions, balanced 3, realistic 4. The purpose comes first, then
questions raised by history (earlier refusal, freelance job, team move, earlier
approval), then general ones rotating by seed and day.

Score = file strength minus penalties: an evasive answer 8, a claim the file or
history contradicts 20, a true statement 0. Good answers never add points, so
they cannot replace a missing paper. Relaxed labels contradicting answers. Time
and other actions are frozen while the interview is open. Entirely fictional.

## Visa chance (`GameEngine.factors`)
The decision is drawn from a chance the player can see; it is fiction and
predicts nothing. Never a factor: looks, name, nationality.

- File: score at or above the approval mark 68 plus the surplus points; between
  the two marks 30 to 65; below the second mark 0 to 25. A score of 0 is 0.
- Country: (predictability + capacity − complexity − density) × score / 200.
- Route condition: +5 met, −5 missed. Italy: savings of five fees. Germany: 24
  months in the job (student: family 60). France: statement issued within 14
  days. Japan: no refusal and organisation 2. Canada: family 60. United Kingdom:
  6 leave days unused. United States: one approved application before.
- Work situation: salaried 0; owner +5 with six fees saved, else −2; student +4
  with family 60, else −3.
- Time in job (not students): +4 from 36 months, −5 under 12. Accepting the job
  offer restarts it.
- Savings: +5 with four fees or more, −5 below one fee.
- Money left monthly: +3 from 400, −3 at 150 or less.
- Work performance: +4 from 70, −4 below 35.
- Record: +3 per approval (max 9), −6 per refusal (max 12).

Condition, work situation and time in job are scaled down when the score is
below the second mark, so they cannot carry or sink a thin file. Saves before
version 10 load as salaried with 24 months.

Capped at 0 to 97. The draw uses the career seed and the day, so reloading does
not change it. Missed draw: more documents if the score reaches the second mark,
otherwise refusal.

## Trips (`lib/engine/trip.dart`)
One optional trip per approval. Departure in 5, 15 or 30 days (flight price 130,
100 or 80%); 3 or 5 days, each costing a day of leave; direct (300) or stopover
(180) flight, scaled by the route fee; hostel (30), hotel (70) or a friend's home
(0, needs friendship 75) per day, plus 30 daily spending. Difficulty scales the
total. Booking pays at once. No world events fire during the trip; it ends after
three moments, lowers stress by 20 and applies the flight and bed effects. All
prices are fictional.

## People and news (`lib/engine/people.dart`, `lib/engine/news.dart`)
Four fictional people (family, friend, manager, travel adviser). The line they
say depends on state and history; a reply applies its effects and that person
waits 10 days. Talking does not use the day's action.

Every 14 days a headline is drawn from the seed; the first period is quiet.
It can lengthen or shorten new appointment waits (+7 / -5 days), raise the fee
15%, change paper costs (75% / 120%) or raise overtime pay 50%.

A "more documents" result clears any negative file note, so the next attempt is
judged on the papers again.

## Career
A year is 360 days. Leave no longer accrues monthly: each new year grants 12, 10
or 8 days (relaxed, balanced, realistic) plus at most 3 carried over. Targets for
different cities visited are 1, 3 and 5 by the end of years one to three. The
career is complete once all five are seen and at least a year has passed; after
day 1080 it has ended either way, and play may continue.

## Visa types
Tourist: route papers. Business: plus invitation; purpose +4 at performance 60+, else -4.
Family: invitation instead of reservation; +4 at family tie 60+, else -4.
Study: invitation, no reservation or itinerary; +4 for students, else -6.
Weighted by difficulty like the other factors; fixed once an appointment is booked.

## After a refusal
Appeal: half the fee, one per refusal, answered after 14 days by a fresh roll on
the refused file strength. Losing it leaves retry or another country.

## Real-time waits (`lib/engine/waits.dart`)
Decision: 10 real minutes (told as 12 days). Appeal: 20 (told as 14). The result is
drawn when submitted and sealed; time and boosts never change it. A boost halves
what is left, at most twice; premium skips the video. A device clock set back adds
no waiting; set forward it shortens the wait (accepted, offline game).
