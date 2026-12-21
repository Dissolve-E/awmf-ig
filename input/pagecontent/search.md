### Querying guidelines and recommendations

This page describes how a third party can query a server that holds content conforming to this
implementation guide. It adds no new content model. It defines nine search parameters for relations
that are already part of the profiles and lists the read and search interactions in a
[CapabilityStatement](CapabilityStatement-cap-guideline-registry-read-search.html).

The use case behind it: reports that assess a treatment, for example health technology assessments,
refer to guidelines to establish what is recommended for a patient population in a treatment
situation, with which strength, and in which version of the guideline. Today such references point
to a whole document. The parameters below let a client ask for the recommendation itself.

#### Why search parameters are needed

Guideline, registry record and recommendation are profiles of `Composition`. Their relations to each
other are expressed in `Composition.relatesTo`: a recommendation is *part of* a guideline, a
recommendation or guideline *replaces* an older one, and a recommendation is *derived from* a PICO
question. FHIR 6.0.0-snapshot1 defines no search parameter on `Composition.relatesTo`. Without
additional parameters these relations can be stored but not queried.

The same holds for two further links. A PICO question is a `Group` whose characteristics reference
the definitions of its population, intervention, comparator and outcomes; the base specification
offers only a composite parameter for this, which cannot be chained. The strength and direction of a
recommendation and the level of consensus are held in a recommendation justification
(`ArtifactAssessment`) that points to the recommendation in `artifact[x]`; the base specification
defines no search parameter for it.

#### Search parameters

| Code | Type | Base | Finds |
|---|---|---|---|
| `part-of` | reference | Composition | the recommendations that are part of a guideline (or of another recommendation) |
| `replaces` | reference | Composition | the guideline or recommendation that replaced a given one |
| `derived-from` | reference | Composition | the recommendations derived from a PICO question |
| `review-status` | token | Composition | recommendations that were added, updated or reaffirmed in a guideline version |
| `pico-population` | reference | Group | the PICO questions that use a given population definition |
| `pico-intervention` | reference | Group | the PICO questions that use a given intervention definition |
| `pico-comparator` | reference | Group | the PICO questions that use a given comparator definition |
| `pico-outcome` | reference | Group | the PICO questions that use a given outcome definition |
| `artifact` | reference | ArtifactAssessment | the justification of a recommendation (strength, direction, level of consensus); the assessments of an evidence |

The target of a relation may be a `Reference` or a `canonical`; the examples of this guide use both.
The three relation parameters and `artifact` select both forms (as the base parameter
`RequestOrchestration-participant` does). A reference target is searched by its literal reference, a
canonical target by its URL, optionally followed by `|` and the version.

The standard parameters `identifier`, `url`, `version`, `type`, `status`, `category` and `entry` of
`Composition` and `value`, `characteristic-value` and `url` of `Group` are used as defined in the base
specification.

#### Example queries

The examples refer to the example guideline *Demenzen* (register number 038-013, version 5.2) with
its recommendation on cognitive tests, and to the example guideline on diffuse large B-cell lymphoma
(register number 018-038, version 1.0) with its recommendation 5.13.

```
# guideline and registry record by register number (both carry the number)
GET [base]/Composition?identifier=http://fhir.awmf.org/guidelines|038-013

# only the guideline
GET [base]/Composition?identifier=http://fhir.awmf.org/guidelines|038-013&type=https://fevir.net/resources/CodeSystem/179423|Guideline

# all recommendations on the server
GET [base]/Composition?type=https://fevir.net/resources/CodeSystem/179423|Recommendation

# all recommendations that are part of this guideline (target given as reference)
GET [base]/Composition?part-of=Composition/Demenzen

# all recommendations that are part of version 1.0 of a guideline (target given as canonical)
GET [base]/Composition?part-of=http://fhir.awmf.org/awmf.ig/Composition/DiffuseLargeBCellLymphomaGuideline|1.0

# of these, the evidence-based ones
GET [base]/Composition?part-of=Composition/Demenzen&category=http://fhir.awmf.org/awmf.ig/CodeSystem/cs-recommendation-synthesis-type|evidence-based

# of these, the ones reaffirmed in this version
GET [base]/Composition?part-of=Composition/Demenzen&review-status=reaffirmed

# the recommendations derived from a PICO question
GET [base]/Composition?derived-from=Group/PICOQuestionRec17

# intervention definitions with a given coded characteristic
GET [base]/Group?characteristic-value=http://snomed.info/sct|71388002$http://snomed.info/sct|1100881000168104
```

#### From a clinical situation to the recommendation and its strength

```
# the PICO questions that use this intervention definition
GET [base]/Group?pico-intervention=Group/PICOInterventionRec17

# in one request: the recommendations whose PICO question has an intervention with this coded value
GET [base]/Composition?derived-from:Group.pico-intervention:Group.value=http://snomed.info/sct|1100881000168104

# the same, restricted to one guideline
GET [base]/Composition?part-of=Composition/Demenzen&derived-from:Group.pico-intervention:Group.value=http://snomed.info/sct|1100881000168104

# the justification of a recommendation: strength, direction, level of consensus
GET [base]/ArtifactAssessment?artifact=Composition/RecommendationCognitiveTestsWhenSuspectingDementia

# the recommendations of a guideline version together with their justifications
GET [base]/Composition?part-of=http://fhir.awmf.org/awmf.ig/Composition/NosokomialePneumonie|3.0&_revinclude=ArtifactAssessment:artifact
```

The second and third query use chained search, which a server may or may not support. Without it the
same path takes three requests: the intervention definition by `value`, the PICO question by
`pico-intervention`, the recommendation by `derived-from`.

#### Open points

- **Two forms for the target of `part-of`.** Of the seven example recommendations, six point to
  their guideline by canonical URL (five of them with the version, for example
  `.../Composition/DiffuseLargeBCellLymphomaGuideline|1.0`) and one by reference
  (`Composition/Demenzen`; it is written as `Reference(Demenzen|5.2)`, but the generated resource
  holds no version). Only the canonical form carries the guideline version. A client has to know
  which form a server uses. Agreeing on one form would make "the recommendations of version X" a
  single, predictable query.
- **Guideline versions.** How several versions of one guideline coexist on a server (one resource
  per version, linked by `replaces`, or the history of one resource) is not stated yet.
- **Validity at a date.** The registry record carries the effective period; only its end is
  mandatory. A date search parameter on it would answer "which version was valid on a given day".
  It is left out of this draft until the semantics of the period start are agreed.
- **Completeness.** A client cannot tell an empty result ("no recommendation on this topic") from
  missing data unless a guideline version states that all its recommendations are available in
  structured form. The inherited `recommendations` section of the guideline could carry this.
- **Recommendations without a PICO question.** The path from a coded population or intervention to
  the recommendation runs through the PICO question. In the examples one of seven recommendations
  has one, and only its intervention definition carries a coded characteristic; its population is
  described as text. Where the coded population and action of the other recommendations (for
  example those based on expert consensus) should be held, and how they are then searched, is open.
- **Chained search.** Whether a server has to support chained search and `_revinclude` for the
  parameters above is open.
- **Search by strength of recommendation.** "All strong recommendations of a guideline version"
  needs a token parameter on the rating components of the justification. It is left out of this
  draft.
