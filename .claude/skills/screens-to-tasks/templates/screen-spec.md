# Screen: <Screen Name>

**Source:** <screenshot filename / Figma frame name>
**Flow:** <which user journey this belongs to>
**Mode:** greenfield | incremental

## Element Inventory

List every element actually visible in the image. Don't invent; don't omit.

| Element | Type | Behavior / Action | Data shown or submitted |
|---------|------|-------------------|-------------------------|
| e.g. "Continue" button | button | submits form, → next screen | sends {field1, field2} |
| e.g. Country pill | label | display only | country name (string) |

## Data Requirements

- **Reads:** what data this screen must fetch and from where (entity/endpoint if known)
- **Writes:** what it submits/creates/updates
- **Validation visible in design:** field limits, required markers, formats

## Navigation

- **Entered from:** <screen(s)>
- **Exits to:** <screen(s) and on what action>

## Not Shown (candidate gaps)

States and cases the design does not depict — each is a likely Open Question:
- Empty state? Loading state? Error state?
- What happens on failure / no data / permission denied?
- Edge cases implied but not drawn

## Incremental mode only — Gap Table

(Only when a backend/app already exists.)

| Design Element | Current Behavior / Response | Gap (exact change needed) |
|----------------|-----------------------------|---------------------------|
| | | |

## Open Questions

Numbered list of everything ambiguous or multi-valued. These feed Stage 2.
1.
2.
