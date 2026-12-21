{% include variables.md %}
{% assign id = {{include.id}} %}
{% assign resource = site.data.structuredefinitions.[id] %}

### Guidance

This extension records the **date on which the content of a composition was last reviewed**. A review confirms or revises the content periodically and does not change the approval date. It brings the `lastReviewDate` element of the FHIR metadata resources to `Composition`, which has no such element.

#### Context

This extension can be applied to `Composition` resources. The [Guideline Registry Record][SD:Guideline Registry Record] uses it as the slice `guidelineLastReviewDate`.

#### Value Type

The value is a `date`.

#### Related Extensions

- [Composition Approval Date][SD:Composition Approval Date] – date of the approval of the content
- [Composition Effective Period][SD:Composition Effective Period] – period during which the content is valid

#### Example Usage

```fsh
* extension[guidelineLastReviewDate].valueDate = "2026-02-15"
```

{% capture resource_inheritance %}
This profile of a FHIR {{resource.type}} is derived from the [{{resource.base | split: '/' | last}}]({{resource.base}}) FHIR resource.
{% endcapture %}

{{ resource_inheritance | strip_newlines }}

{% include link-list.md %}
