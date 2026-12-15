// A requirements statement: what a server holding content of this IG needs to offer
// so that a third party can read and search guidelines and recommendations.
// It describes no existing server.

Instance: cap-guideline-registry-read-search
InstanceOf: CapabilityStatement
Usage: #definition
Title: "AWMF Guideline Registry: read and search (requirements)"
Description: "Read and search interactions a guideline registry server should support so that guidelines and recommendations can be queried from outside."
* url = "http://fhir.awmf.org/awmf.ig/CapabilityStatement/cap-guideline-registry-read-search"
* name = "AWMFGuidelineRegistryReadSearch"
* status = #draft
* experimental = false
* date = "2026-12-12"
* publisher = "AWMF e.V."
* kind = #requirements
* fhirVersion = #6.0.0-snapshot1
* format[+] = #json
* format[+] = #xml
* description = "Read-only requirements. Composition carries guidelines, registry records and recommendations; Group carries PICO questions and their population, intervention, comparator and outcome definitions; ArtifactAssessment carries the justification of a recommendation (strength, direction, level of consensus) and the evidence assessments."

* rest[+].mode = #server

* rest[=].resource[+]
  * type = "Composition"
  * supportedProfile[+] = Canonical(AWMFGuideline)
  * supportedProfile[+] = Canonical(AWMFGuidelineRegistryRecord)
  * supportedProfile[+] = Canonical(Recommendation)
  * interaction[+].code = #read
  * interaction[+].code = #vread
  * interaction[+].code = #search-type
  * searchInclude[+] = "Composition:part-of"
  * searchInclude[+] = "Composition:derived-from"
  * searchInclude[+] = "Composition:entry"
  * searchRevInclude[+] = "Composition:part-of"
  * searchRevInclude[+] = "ArtifactAssessment:artifact"
  * searchParam[+]
    * name = "identifier"
    * type = #token
    * documentation = "AWMF register number of a guideline, or the official identifier of a recommendation."
  * searchParam[+]
    * name = "url"
    * type = #uri
    * documentation = "Canonical URL of a guideline or recommendation; the value a part-of or replaces search by canonical refers to."
  * searchParam[+]
    * name = "version"
    * type = #token
  * searchParam[+]
    * name = "type"
    * type = #token
    * documentation = "Distinguishes guideline, registry record and recommendation."
  * searchParam[+]
    * name = "status"
    * type = #token
  * searchParam[+]
    * name = "category"
    * type = #token
    * documentation = "Synthesis type and clinical application type of a recommendation."
  * searchParam[+]
    * name = "entry"
    * type = #reference
    * documentation = "Resources referenced from sections, e.g. the population Group of a recommendation."
  * searchParam[+]
    * name = "part-of"
    * definition = Canonical(sp-composition-part-of)
    * type = #reference
  * searchParam[+]
    * name = "replaces"
    * definition = Canonical(sp-composition-replaces)
    * type = #reference
  * searchParam[+]
    * name = "derived-from"
    * definition = Canonical(sp-composition-derived-from)
    * type = #reference
  * searchParam[+]
    * name = "review-status"
    * definition = Canonical(sp-recommendation-review-status)
    * type = #token

* rest[=].resource[+]
  * type = "Group"
  * supportedProfile[+] = Canonical(PICOQuestion)
  * supportedProfile[+] = Canonical(ConceptualCohortDefinitionPopulation)
  * supportedProfile[+] = Canonical(ConceptualCohortDefinitionIntervention)
  * supportedProfile[+] = Canonical(ConceptualCohortDefinitionComparator)
  * supportedProfile[+] = Canonical(ConceptualCohortDefinitionOutcome)
  * interaction[+].code = #read
  * interaction[+].code = #search-type
  * searchInclude[+] = "Group:pico-population"
  * searchInclude[+] = "Group:pico-intervention"
  * searchInclude[+] = "Group:pico-comparator"
  * searchInclude[+] = "Group:pico-outcome"
  * searchParam[+]
    * name = "value"
    * type = #token
    * documentation = "Coded value of a characteristic of a population, intervention, comparator or outcome definition."
  * searchParam[+]
    * name = "characteristic-value"
    * type = #composite
    * documentation = "Code and coded value of a characteristic of a population, intervention, comparator or outcome definition."
  * searchParam[+]
    * name = "url"
    * type = #uri
  * searchParam[+]
    * name = "pico-population"
    * definition = Canonical(sp-group-pico-population)
    * type = #reference
  * searchParam[+]
    * name = "pico-intervention"
    * definition = Canonical(sp-group-pico-intervention)
    * type = #reference
  * searchParam[+]
    * name = "pico-comparator"
    * definition = Canonical(sp-group-pico-comparator)
    * type = #reference
  * searchParam[+]
    * name = "pico-outcome"
    * definition = Canonical(sp-group-pico-outcome)
    * type = #reference

* rest[=].resource[+]
  * type = "PlanDefinition"
  * interaction[+].code = #read

* rest[=].resource[+]
  * type = "ArtifactAssessment"
  * supportedProfile[+] = Canonical(RecommendationJustification)
  * interaction[+].code = #read
  * interaction[+].code = #search-type
  * searchInclude[+] = "ArtifactAssessment:artifact"
  * searchParam[+]
    * name = "artifact"
    * definition = Canonical(sp-artifactassessment-artifact)
    * type = #reference
    * documentation = "The recommendation a justification belongs to, or the evidence an assessment is about."
