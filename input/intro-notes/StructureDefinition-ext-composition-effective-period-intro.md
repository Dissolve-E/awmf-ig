{% include variables.md %}
{% assign id = {{include.id}} %}
{% assign resource = site.data.structuredefinitions.[id] %}

### Guidance

This extension records the **period during which the content of a composition is or was intended to be in effect**. The period is independent of the publication and review dates: a guideline published in 2025 can be valid until 2030. It brings the `effectivePeriod` element of the FHIR metadata resources to `Composition`, which has no such element.

#### Context

This extension can be applied to `Composition` resources. The [Guideline Registry Record][SD:Guideline Registry Record] uses it as the slice `guidelineEffectivePeriod`.

#### Value Type

The value is a `Period`.

#### Related Extensions

- [Composition Approval Date][SD:Composition Approval Date] – date of the approval of the content
- [Composition Last Review Date][SD:Composition Last Review Date] – date of the last content review

#### Example Usage

```fsh
* extension[guidelineEffectivePeriod].valuePeriod
  * start = "2025-03-01"
  * end = "2030-02-28"
```

{% capture resource_inheritance %}
This profile of a FHIR {{resource.type}} is derived from the [{{resource.base | split: '/' | last}}]({{resource.base}}) FHIR resource.
{% endcapture %}

{{ resource_inheritance | strip_newlines }}

{% include link-list.md %}
