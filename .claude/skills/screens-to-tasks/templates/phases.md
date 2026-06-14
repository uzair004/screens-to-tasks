# Phases

Capabilities ordered as a dependency DAG (NOT screen order). Sequencing rules:
foundation first → producer before consumer → mock before real → polish/docs last.

## Dependency overview

```
<ASCII DAG: which phase depends on which>
```

## Phase <N>: <Name>

- **Goal:** <business capability delivered>
- **Depends on:** <phase(s) or —>
- **Delivers (screens/capabilities):** <list>
- **Exit gate:** <concrete deliverable that means "done" — e.g. integration doc, API contract, passing smoke suite>

(repeat per phase)
