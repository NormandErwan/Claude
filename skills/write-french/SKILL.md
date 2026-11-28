---
name: write-french
version: 1.7.1
description: "Use when the output is French - a chat reply in French, or a French markdown deliverable such as a guide, a report or a synthesis - including when the user writes in French and expects French back. Prevents French that reads as translated English: word-for-word calques, sentences compressed until the meaning is gone, jargon used before it is defined, invented turns of phrase."
---

# Write French

## Overview

French produced without care keeps English thinking under French words. A native
reader rarely calls it wrong; they call it foreign, and they slow down to guess
what was meant.

**Core principle:** write the sentence a French speaker would have written to say
that thing - not the French translation of the English sentence.

The `write-documents` skill owns the language-neutral rules: one idea per
sentence, no idea twice, define every reference at first use, self-contained
text. This skill covers what is specific to French.

Rules below are in English, examples in French with their accents. A translated
example proves nothing about French.

## When to Use

- Any French output: chat replies, guides, reports, syntheses
- The user writes in French, so the reply is French

**Not for:** skills, commit messages, PR bodies, code, code comments,
README files and manifests - English by repo rule.

## Concision Has A Floor

Test: was a subject, a verb, an article, a preposition or a linking word that
carries the meaning cut to shorten the sentence? Put it back. The `write-documents`
Overview owns this floor: cut an idea the reader does not need, never a word a
sentence needs. The test also applies to French chat replies.

## The Six Defects

### 1. Calque - English phrasing carried over word for word

The phrase only makes sense once translated back into English. Test: translate
it back; if the English reads better, the French is a calque.

| Instead of | Write |
|---|---|
| « Tu seras moins souvent l'expert de la pièce » | « Tu ne seras plus le plus compétent de l'équipe sur chaque sujet » |
| « le bruit venu d'en haut » | « les demandes et les urgences de la direction » |
| « Fréquent et petit vaut mieux que rare et solennel » | « Mieux vaut un retour court et régulier qu'un long entretien une fois par an » |
| « c'est un défaut de conception » (d'une équipe) | « c'est ton organisation qui est en cause, pas les personnes » |

### 2. Compression that costs the meaning

A word carrying the meaning was dropped to make the sentence shorter.

The excuse changes, the defect doesn't. A writer who prizes saying a lot in a
few words will drop a verb or a referent on the second half of a sentence and
call the result elegant - « X ne fait pas ceci, Y si » (Y does, but the verb
that says so is never written again). It isn't elegant: a reader has to
silently supply whatever was left out, on the writer's behalf, before the
sentence closes. Test: say the sentence once, aloud, as if to someone hearing
it for the first time. If a word is missing before they'd understand it, put
the word back - a shorter sentence that costs the reader a reconstruction is
not concise, per the concision floor above.

| Instead of | Write |
|---|---|
| « Ta valeur devient indirecte » | « Ce que tu apportes passe désormais par le travail des autres » |
| « jamais annulé - déplacé au pire » | « Ne l'annule jamais : au pire, déplace-le » |
| « Réversible et peu coûteuse : tranche vite, seul » | « Quand la décision est réversible et peu coûteuse, tranche vite et seul » |
| « La procédure ne change pas, son destinataire si » | « La procédure reste la même. Seul le destinataire de ce qu'elle produit change. » |

### 3. Term used before being defined

Test: could the sentence itself say, in French, what this reference stands for
and why it is here? If not, the reference is undefined. The `write-documents`
rule `define-terms` owns this defect, named persons, acronyms and lists of names
included. The test also applies to French chat replies.

Stricter than `define-terms`: in French text, no reader is exempt. A term the
reader uses every day, or a standard of their field, still gets its gloss. A
field-fluent writer does not see their own jargon as jargon (`evidence.md`).

French-specific: an English term with an established French equivalent gets the
French word in prose. This covers a repository's own English term (a file's
nickname, a process name: ledger, handoff, hook) and any English technical term.
Add the English term in parentheses at first use if the reader may know it under
that name. Keep the English name alone only as a file path or a command. A
borrowing already established in French stays (« le Web »).

| Instead of | Write |
|---|---|
| « Tu as maintenant un pouvoir asymétrique » | « Tu évalues les autres, ils ne t'évaluent pas : la même remarque n'a plus le même poids » |
| « le critère testable d'INVEST » | « le critère testable d'INVEST - la grille en six critères (Independent, Negotiable, Valuable, Estimable, Small, Testable) qui évalue une user story » |
| « le slicing des tâches » | « le découpage des tâches » |
| « Le ledger compte 17 entrées » | « Le registre des rétrospectives compte 17 entrées » |

### 4. Wrong or non-existent French

| Instead of | Write |
|---|---|
| « N'intervient que si le résultat est en jeu » | « N'interviens que si le résultat est en jeu » |
| « en public et en précis » | « en public et de façon précise » |

### 5. Lexical ambiguity

The first reading is not the intended one, the turn of phrase was invented, or a
precise/established term was swapped for one that only sounds more idiomatic and
the meaning drifted in the process. In a technical, legal or administrative
register, native means the specialist's exact term, not a looser paraphrase -
check that a swap means exactly the same thing before trusting that it reads
more fluently. This is different from defect 3: there, the term is undefined for
the reader; here, the term was correct and got traded away.

| Instead of | Write |
|---|---|
| « Les gens se contredisent en réunion » | « Les gens osent contredire les autres en réunion » |
| « pèse lourd chez l'autre » | « prend beaucoup d'importance pour la personne qui la reçoit » |
| « une contestation orale ne vaut plus rien » | « une contestation orale ne vaut rien » |

### 6. One sentence, several ideas

Test: the sentence holds two clauses that could each stand alone as a complete
sentence -> split it at the joint. Unlike defect 2, nothing is missing. The
`write-documents` rule `one-idea` owns this defect. The test also applies to
French chat replies.

French-specific: a semicolon rarely earns its place in French prose. Several
parallel claims chained by semicolons -> announce the group in a lead sentence,
then give each claim its own sentence. A colon announcing the group does the job
the semicolons were asked to do.

| Instead of | Write |
|---|---|
| « Il ne correspond ni à une couche (« la base de données »), ni à un composant (« le service d'authentification »). » | « Il ne correspond pas à une couche, comme « la base de données ». Il ne correspond pas non plus à un composant, comme « le service d'authentification ». » |
| « se lit mieux que « Import d'un fichier conforme », et c'est la forme employée par les patterns du §4 » | « « Importer un fichier conforme » se lit mieux que « Import d'un fichier conforme ». C'est aussi la forme employée par les patterns du §4. » |
| « Trois signaux le confirment : la charge a doublé sans aide supplémentaire ; les retards s'accumulent depuis trois semaines ; deux personnes ont demandé un point individuel cette semaine » | « Trois signaux le confirment. La charge a doublé sans aide supplémentaire. Les retards s'accumulent depuis trois semaines. Deux personnes ont demandé un point individuel cette semaine. » |
| « Ce découpage montre un résultat utilisable dès la première tranche, alors qu'un découpage en couches oblige à finir toute la base de données avant qu'un seul écran fonctionne » | « Ce découpage montre un résultat utilisable dès la première tranche. Un découpage en couches oblige au contraire à finir toute la base de données avant qu'un seul écran fonctionne. » |

## Review Pass - Markdown Deliverables Only

Required before delivering a French guide, report or synthesis. Not required for
chat replies: applying the rules while writing is enough there.

1. Read each sentence against the six defects, one category at a time. Mixing
   the categories in one pass hides the ones you are not looking for.
2. Rewrite only the sentences that actually hit a defect. A sentence with none
   stays untouched - polishing a clean sentence for style, not to fix a listed
   defect, is how new defects get introduced.
3. Rewrite each hit, then re-check the rewrite against all six. Removing a
   calque by compressing further moves the defect into category 2, it does not
   remove it.
4. Last check on the whole text: no English term that has an established French
   one, every sentence has a subject and a verb.
5. Grill the sentences you found yourself admiring. A sentence that struck you
   as tight, elegant or well-turned while writing it is exactly the one to
   interrogate - the same way a design decision gets questioned before it is
   accepted, not after. Ask what it assumes the reader already knows or can
   reconstruct alone: which word, referent or link did you leave for them to
   supply? Say the sentence once, aloud, as if to someone hearing it for the
   first time with no access to the rest of the document. If they would
   stumble, or need it twice, the elegance was yours, not theirs - rewrite it.
   This step exists because defects 1-6 are patterns, and a sentence can be
   hard to parse on one read without matching any of them by the letter -
   grill it anyway; the reader doesn't care which numbered defect it was.
   Default to plain, direct phrasing over any rhetorical construction -
   cleft sentence (« C'est X qui... »), elliptical antithesis (« X ne fait
   pas ceci, Y si »), a subject-verb-splitting aside (« Le projet — lancé
   en janvier, repoussé deux fois — a finalement livré »), or other. It
   earns its place only by being clearer, never denser: dense rhetoric is
   exactly what makes a writer misjudge their own sentence as elegant, so
   it gets no benefit of the doubt.

## Red Flags - Stop And Rewrite

- The English back-translation reads better than your French
- An adjective doing the work of a noun (« Fréquent et petit vaut mieux... »)
- A colon or a dash standing in for the verb
- An abstract noun carrying the sentence: valeur, impact, niveau, dimension
- A cleft sentence, elliptical antithesis, subject-verb-splitting
  parenthetical, or other rhetorical construction kept over its plain
  rewrite without the rhetoric being clearer
- You noticed a sentence was elegant before you noticed whether it was clear
- A sentence you rewrote though it hit none of the six defects
- An imperative form you did not actually check
- A turn of phrase you cannot recall ever hearing

## Common Mistakes

- Shortening a clumsy sentence instead of rewriting it - defect 2 replaces defect 1
- Treating « toxique », « asymétrique », « indirect » as explanations
- Treating jargon as a management-only problem - a legal term of art
  (« contradictoire ») or a trade word (« pousse ») needs the same gloss
- Swapping a precise term for a more idiomatic-sounding one and drifting the
  meaning in the process - « ne vaut plus rien » is not « ne vaut rien »
- Rewriting a sentence that had no defect, for style alone
- Leaving two independent claims joined by « et », « : » or « — » because each
  half, alone, is grammatically fine - defect 6 is about idea count, not grammar
- Treating a sentence's tightness as evidence it is good, instead of testing
  whether a first-time listener would parse it in one pass - cleverness is the
  writer's reward, not the reader's; the grill step exists to catch this
- Keeping a cleft sentence, elliptical antithesis, or subject-verb-splitting
  parenthetical on a dense rhetorical register because it parses without a
  defect, instead of defaulting to the plain phrasing - passing the six
  defects is not a reason to prefer rhetoric
- Running the review pass on a chat reply, or skipping it on a deliverable

## Real-World Impact

Benchmark history and per-version rationale: see `evidence.md`.
