// Search parameters for the elements of a PICO question.
//
// A PICOQuestion is a Group whose characteristics (population, intervention, comparator,
// outcome) reference the Groups that define these elements. FHIR 6.0.0-snapshot1 offers only
// the composite parameter characteristic-reference for this, which cannot be chained. With a
// reference parameter per element a client can go from a coded population or intervention to
// the PICO question and, with the derived-from parameter of Composition, on to the
// recommendation in one request.

Instance: sp-group-pico-population
InstanceOf: SearchParameter
Usage: #definition
Title: "Group pico-population"
Description: "Finds PICO questions by the definition of their population."
* insert rs-searchparameter-meta(Group)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-group-pico-population"
* name = "GroupPicoPopulation"
* description = "Returns Groups whose characteristic with the code population references the given Group. In this IG: the PICOQuestions that use a given population definition."
* code = #pico-population
* type = #reference
* expression = "Group.characteristic.where(code.coding.where(system = 'http://fhir.awmf.org/awmf.ig/CodeSystem/cs-pico' and code = 'population').exists()).value.ofType(Reference)"
* target[+] = "Group"

Instance: sp-group-pico-intervention
InstanceOf: SearchParameter
Usage: #definition
Title: "Group pico-intervention"
Description: "Finds PICO questions by the definition of their intervention."
* insert rs-searchparameter-meta(Group)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-group-pico-intervention"
* name = "GroupPicoIntervention"
* description = "Returns Groups whose characteristic with the code intervention references the given Group. In this IG: the PICOQuestions that use a given intervention definition."
* code = #pico-intervention
* type = #reference
* expression = "Group.characteristic.where(code.coding.where(system = 'http://fhir.awmf.org/awmf.ig/CodeSystem/cs-pico' and code = 'intervention').exists()).value.ofType(Reference)"
* target[+] = "Group"

Instance: sp-group-pico-comparator
InstanceOf: SearchParameter
Usage: #definition
Title: "Group pico-comparator"
Description: "Finds PICO questions by the definition of their comparator."
* insert rs-searchparameter-meta(Group)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-group-pico-comparator"
* name = "GroupPicoComparator"
* description = "Returns Groups whose characteristic with the code comparator references the given Group. In this IG: the PICOQuestions that use a given comparator definition."
* code = #pico-comparator
* type = #reference
* expression = "Group.characteristic.where(code.coding.where(system = 'http://fhir.awmf.org/awmf.ig/CodeSystem/cs-pico' and code = 'comparator').exists()).value.ofType(Reference)"
* target[+] = "Group"

Instance: sp-group-pico-outcome
InstanceOf: SearchParameter
Usage: #definition
Title: "Group pico-outcome"
Description: "Finds PICO questions by the definition of their outcome."
* insert rs-searchparameter-meta(Group)
* url = "http://fhir.awmf.org/awmf.ig/SearchParameter/sp-group-pico-outcome"
* name = "GroupPicoOutcome"
* description = "Returns Groups whose characteristic with the code outcome references the given Group. In this IG: the PICOQuestions that use a given outcome definition."
* code = #pico-outcome
* type = #reference
* expression = "Group.characteristic.where(code.coding.where(system = 'http://fhir.awmf.org/awmf.ig/CodeSystem/cs-pico' and code = 'outcome').exists()).value.ofType(Reference)"
* target[+] = "Group"
