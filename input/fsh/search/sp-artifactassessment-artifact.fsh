// Search parameter for the artifact an assessment is about.
//
// The strength of a recommendation, its direction and the level of consensus are held in a
// RecommendationJustification (ArtifactAssessment) that points to the Recommendation in
// ArtifactAssessment.artifact[x]. FHIR 6.0.0-snapshot1 defines only date and identifier as
// search parameters of ArtifactAssessment, so the justification of a given recommendation
// cannot be found with a standard search.

Instance: sp-artifactassessment-artifact
InstanceOf: SearchParameter
Usage: #definition
Title: "ArtifactAssessment artifact"
Description: "Finds assessments by the artifact they are about, e.g. the justification of a recommendation."
* insert rs-searchparameter-meta(ArtifactAssessment)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-artifactassessment-artifact"
* name = "ArtifactAssessmentArtifact"
* description = "Returns ArtifactAssessments whose artifact is the given resource, by reference or by canonical URL. In this IG: the RecommendationJustification of a Recommendation (strength and direction of the recommendation, level of consensus) and the evidence assessments of an Evidence."
* code = #artifact
* type = #reference
* expression = "ArtifactAssessment.artifact.ofType(Reference) | ArtifactAssessment.artifact.ofType(canonical)"
* target[+] = "Composition"
* target[+] = "Evidence"
