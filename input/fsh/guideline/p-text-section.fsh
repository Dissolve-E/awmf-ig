Profile: AWMFTextSection
Parent: Composition
Id: awmf-text-section
Title: "Reusable text section"
Description: "A text section with text and language sub-sections at any depth. Other profiles refer to its Composition.section element."
* ^abstract = true
* section.code 1..1
* section.code.coding 1..1
* section.code = $cs-ebm-ig#text "Text"
* section.code.coding = $cs-ebm-ig#text "Text"
* section insert rs-language-section-nested
