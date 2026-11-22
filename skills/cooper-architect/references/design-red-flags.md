# Design red flags

Each is a reason to revise or reject a sketch.

- **Shallow module.** A large interface that hides little: callers chain several methods to do one thing, or options expose internal stages. Gather capability behind one small interface, not a deep call chain.
- **Leaked knowledge.** One representation, policy, or protocol detail appears in several modules, including re-exported wire types. Parse outside data into domain types behind the interface and keep schemas, framework objects, and protocol details private.
- **Split by time.** Modules split into stages (load, validate, transform, save) that each repeat one representation. Group code by the knowledge it owns.
- **Pass-through.** A method that forwards the same arguments to one of the same shape. Remove it unless it adds policy, translation, or a real abstraction.
- **Split ownership.** More than one module writes or copies the same state. Give it one owner that the rest read from or ask.
- **Two ways to do one thing.** Agents copy whichever they find first. Keep one and delete the rest in the same change.
- **Reachable internals.** Callers can import internals, so they become interface. Make an outside import fail the build.
- **Hand-kept lists.** The same items listed in several places, so an agent updates only the one it found. Derive the rest from one list, or make the build fail when they disagree.
