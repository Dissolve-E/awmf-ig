{% include variables.md %}
{% assign id = {{include.id}} %}
{% assign resource = site.data.structuredefinitions.[id] %}

### Guidance

This abstract profile defines the **reusable text section** of the guideline and recommendation profiles. No instance conforms to it directly: the other profiles refer to its `Composition.section` element with the [contentReferenceProfile](http://hl7.org/fhir/extensions/StructureDefinition-contentReferenceProfile.html) extension (recursive elements in FHIR R6), so that text sections follow the same rules at any depth.

#### Structure

- A text section carries the code `Text` of the EBMonFHIR code system.
- Its sub-sections are either `language` sections or further text sections.
- A `language` section holds the narrative in one language, names the language with the [Section Language][SD:Section Language] extension and has no sub-sections of its own.

#### Validation

A validator applies these rules below the first nested level only if it evaluates the `contentReferenceProfile` extension. HAPI FHIR Core 7.0.4 and the IG Publisher 3.0.2 and later do. Older validators report no false errors, but check text sections only to a depth of two.

#### Example Usage

```fsh
* section[introduction]
  * section[text][+]
    * section[language][+]
      * extension[language].valueCode = #de
      * title = "Einleitung"
      * insert narrative([[Einleitung]])
    * section[language][+]
      * extension[language].valueCode = #en
      * title = "Introduction"
      * insert narrative([[Introduction]])
```

{% capture resource_inheritance %}
This profile of a FHIR {{resource.type}} is derived from the [{{resource.base | split: '/' | last}}]({{resource.base}}) FHIR resource.
{% endcapture %}

{{ resource_inheritance | strip_newlines }}

{% include link-list.md %}
