{% include variables.md %}
{% assign id = {{include.id}} %}
{% assign resource = site.data.structuredefinitions.[id] %}

### Guidance

This extension records the **date on which the content of a composition was approved** by its publisher. It brings the `approvalDate` element of the FHIR metadata resources to `Composition`, which has no such element.

#### Context

This extension can be applied to `Composition` resources. The [Guideline Registry Record][SD:Guideline Registry Record] uses it as the slice `guidelineApprovalDate`.

#### Value Type

The value is a `date`.

#### Related Extensions

- [Composition Last Review Date][SD:Composition Last Review Date] – date of the last content review
- [Composition Effective Period][SD:Composition Effective Period] – period during which the content is valid
- [Publication Date][SD:Publication Date] – date of publication of the current version

#### Example Usage

```fsh
* extension[guidelineApprovalDate].valueDate = "2025-03-01"
```

{% capture resource_inheritance %}
This profile of a FHIR {{resource.type}} is derived from the [{{resource.base | split: '/' | last}}]({{resource.base}}) FHIR resource.
{% endcapture %}

{{ resource_inheritance | strip_newlines }}

{% include link-list.md %}
