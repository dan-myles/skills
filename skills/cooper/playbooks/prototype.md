# Prototype

A prototype is a throwaway tool for making a design call cheaply. It never ships: nothing from `/tmp/cooper-prototype-*` goes into the repo, a branch, or a PR. The real build starts fresh in Feature, with the prototype as reference only.

Speed beats polish. No quality bar, no tests, no plan to agree. Spend the care on the design: offer variations the user didn't ask for, and throw an approach away to try another.

1. Name the decision: which layout, interaction, density, timing, or approach. No decision means no prototype; sort it as Feature.
2. When the direction is open, sum up prior art as a few directions (layouts, palettes, interaction styles) and let the user pick before building.
3. Build in `/tmp/cooper-prototype-<slug>/`, outside the repo's source: plain HTML, CSS, and JS (or the lightest stack) for a visual call, the smallest script for a behavior or timing call. No production framework, no tests, no abstractions.
4. Put labeled alternatives behind one switcher (buttons or keys), per `exhaust-the-design-space`. Variants differ in kind, not shade.
5. Observe it as the user would; that is the test. Screenshot each variant and drive the interaction, or log the timing and print the output.
6. Catch the user up per **Catch the user up first** in the skill, then present the variants, tradeoffs, and your pick. **Checkpoint:** wait for their choice. It goes to Feature for the real build, through `cooper-architect` when it needs a shape.

**Reply:** the variants, the evidence (screenshots, or observed output or timing), the tradeoffs, your pick, and the scratch path. Say plainly that the prototype is throwaway. **Show:** the variants behind their switcher, inline with `show_visual` when they fit its contract, else attached.
