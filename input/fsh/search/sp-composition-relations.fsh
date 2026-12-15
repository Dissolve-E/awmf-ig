// Search parameters for relations that the profiles of this IG already define.
//
// Guideline and Recommendation are both Composition profiles. Their relations
// (part-of, replaces, derived-from) live in Composition.relatesTo, and FHIR 6.0.0-snapshot1
// defines no search parameter on Composition.relatesTo. Without these parameters a client
// cannot ask for "all recommendations of this guideline" with a standard search.
//
// The target of a relation may be a Reference or a canonical; the examples of this IG use both
// (Reference(Demenzen) and Canonical(DiffuseLargeBCellLymphomaGuideline|1.0)). The expressions
// therefore select both, as the base parameter RequestOrchestration-participant does.

Instance: sp-composition-part-of
InstanceOf: SearchParameter
Usage: #definition
Title: "Composition part-of"
Description: "Finds recommendations by the guideline they are part of."
* insert rs-searchparameter-meta(Composition)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-composition-part-of"
* name = "CompositionPartOf"
* description = "Returns Compositions whose relatesTo of type part-of points to the given Composition, by reference or by canonical URL (optionally with version). In this IG: the Recommendations that are part of a Guideline; the examples also use the relation for a Recommendation that is part of another Recommendation."
* code = #part-of
* type = #reference
* expression = "Composition.relatesTo.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/artifact-relationship-type' and code = 'part-of').exists()).target.ofType(Reference) | Composition.relatesTo.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/artifact-relationship-type' and code = 'part-of').exists()).target.ofType(canonical)"
* target[+] = "Composition"

Instance: sp-composition-replaces
InstanceOf: SearchParameter
Usage: #definition
Title: "Composition replaces"
Description: "Finds the guideline or recommendation that replaces a given one."
* insert rs-searchparameter-meta(Composition)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-composition-replaces"
* name = "CompositionReplaces"
* description = "Returns Compositions whose relatesTo of type replaces references the given Composition. In this IG: the newer Guideline or Recommendation that replaced an older one."
* code = #replaces
* type = #reference
* expression = "Composition.relatesTo.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/artifact-relationship-type' and code = 'replaces').exists()).target.ofType(Reference) | Composition.relatesTo.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/artifact-relationship-type' and code = 'replaces').exists()).target.ofType(canonical)"
* target[+] = "Composition"

Instance: sp-composition-derived-from
InstanceOf: SearchParameter
Usage: #definition
Title: "Composition derived-from"
Description: "Finds recommendations by the PICO question they are derived from."
* insert rs-searchparameter-meta(Composition)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-composition-derived-from"
* name = "CompositionDerivedFrom"
* description = "Returns Compositions whose relatesTo of type derived-from references the given resource. In this IG: the Recommendations derived from a PICOQuestion (Group)."
* code = #derived-from
* type = #reference
* expression = "Composition.relatesTo.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/artifact-relationship-type' and code = 'derived-from').exists()).target.ofType(Reference) | Composition.relatesTo.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/artifact-relationship-type' and code = 'derived-from').exists()).target.ofType(canonical)"
* target[+] = "Group"

Instance: sp-recommendation-review-status
InstanceOf: SearchParameter
Usage: #definition
Title: "Recommendation review status"
Description: "Finds recommendations by their review status in the current guideline version (added, updated, reaffirmed)."
* insert rs-searchparameter-meta(Composition)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-recommendation-review-status"
* name = "RecommendationReviewStatus"
* description = "Returns Recommendations by the code of the RecommendationReviewStatus extension."
* code = #review-status
* type = #token
* expression = "Composition.extension('http://fhir.awmf.org/awmf.ig/StructureDefinition/ext-recommendation-review-status').extension('review-status').value.ofType(CodeableConcept)"
