{% include variables.md %}
{% assign id = {{include.id}} %}
{% assign resource = site.data.structuredefinitions.[id] %}

### Guidance

This profile represents an **Evidence Overall Quality Assessment** – a structured rating of the certainty of the body of evidence for one outcome.

#### Capturing Certainty of Evidence Using Structured Ratings

To transparently represent the certainty of evidence for specific outcomes, guideline developers capture evidence assessments as structured data. An assessment names the rating system that was used (for example GRADE or Oxford 2011) and the overall certainty of the evidence; the profiles of the rating systems add the domain-specific ratings that a system defines.

Each instance assesses one piece of evidence, usually an [Outcome Evidence][SD:Outcome Evidence] resource with the findings for the outcome. The `content[outcome]` slice can name the outcome explicitly.

##### Example: General Structure

```fsh
Instance: EvidenceCertaintyExample
InstanceOf: evidence-overall-quality-assessment
Usage: #example
* artifactReference = Reference(OutcomeEvidenceMortality)
* content[ratingSystem].classifier = $cs-evidence-rating-system#GRADE "GRADE"
* content[overall].classifier = $cs-certainty-rating#moderate "Moderate quality"
* content[outcome].relatesTo.targetReference = Reference(OutcomeMortality)
```

The example states that the GRADE system was used to rate the evidence for the outcome, and that the overall certainty of the evidence is "moderate". SUSHI fills in the values the profile fixes (the `type` of each slice and `workflowStatus`).

##### Rating Systems

Where a profile exists for the rating system, use it; it fixes the rating system and adds the domains of the system:

- [Evidence Overall Assessment GRADE][SD:Evidence Overall Assessment GRADE] adds the GRADE certainty domains (inconsistency, indirectness, imprecision, publication bias, dose-response gradient, plausible confounding, large effect).
- [Evidence Overall Assessment Oxford 2011][SD:Evidence Overall Assessment Oxford 2011] rates the level of evidence according to the Oxford 2011 levels.

The internal validity of a single source (a study, a systematic review or a guideline) is rated with the profiles derived from [Evidence Internal Validity Assessment][SD:Evidence Internal Validity Assessment], for example [Evidence Internal Assessment AGREE II][SD:Evidence Internal Assessment AGREE II] for guidelines.

##### Linking to Recommendations

A [Recommendation Justification][SD:Recommendation Justification] links the assessment to the recommendation it supports, with one `content[evidenceRating]` entry per outcome:

```fsh
* content[evidenceRating][+]
  * component[ratingSystem].classifier = $cs-evidence-rating-system#GRADE "GRADE"
  * component[levelOfEvidence].classifier = $cs-certainty-rating#moderate "Moderate quality"
  * component[outcome].relatesTo.targetReference = Reference(OutcomeMortality)
  * component[overallQualityOfEvidence].relatesTo.targetReference = Reference(EvidenceCertaintyExample)
```

This structured approach lets both automated systems and human readers trace how the certainty of evidence influenced the recommendations.

{% capture resource_inheritance %}
This profile of a FHIR {{resource.type}} is derived from the [{{resource.base | split: '/' | last}}]({{resource.base}}) FHIR resource.
{% endcapture %}

{{ resource_inheritance | strip_newlines }}

{% include link-list.md %}
