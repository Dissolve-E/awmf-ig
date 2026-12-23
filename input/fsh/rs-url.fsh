RuleSet: rs-url(type, id)
* ^url = "https://fhir.awmf.org/ig/{type}/{id}"

RuleSet: rs-extension-url(id)
* insert rs-url(Extension, {id})
