# Written on the Wall II — Graph Conjecture 137 (Lean 4)

[![CI](https://github.com/acikgozibrahim032-hub/graph-conjecture-137-lean4/actions/workflows/ci.yml/badge.svg)](https://github.com/acikgozibrahim032-hub/graph-conjecture-137-lean4/actions/workflows/ci.yml)

A complete, self-contained Lean 4 formalization of **Written on the Wall II, Conjecture 137** (`WrittenOnTheWallII.GraphConjecture137.conjecture137`), prepared for [Palomar](https://palomar-registry.org/) ([submission form](https://submit.palomar-registry.org/)) and linked from [`google-deepmind/formal-conjectures#10818`](https://github.com/google-deepmind/formal-conjectures/pull/10818).

## Theorem Statement

For every finite simple connected graph $G$ on $n \ge 2$ vertices (`[Nontrivial α]`):

$$\mathrm{path}(G) \ge \frac{4}{p(\overline{G})},$$

where:
- $\mathrm{path}(G)$ (`SimpleGraph.path G`) is the number of vertices in a largest induced path of $G$, and
- $p(\overline{G})$ (`SimpleGraph.pathCoverNumber Gᶜ`) is the path covering number of the complement $\overline{G}$.

*(The hypothesis $n \ge 2$ is necessary: for the one-vertex graph, $\mathrm{path}(G) = 1 < 4 = 4 / p(\overline{G})$.)*

## Proof Summary (via Seinsche's Theorem)

1. Since $\alpha$ is nontrivial, $p(\overline{G}) \ge 1$, so the inequality is equivalent to $4 \le \mathrm{path}(G) \cdot p(\overline{G})$.
2. If $\mathrm{path}(G) \ge 4$, the bound holds immediately from $p(\overline{G}) \ge 1$.
3. Otherwise $\mathrm{path}(G) \le 3$, so $G$ contains no induced $P_4$ (i.e. $G$ is a cograph). By **Seinsche's theorem (1974)** — proved in full by strong induction on $|S|$ inside `GraphConjecture137.lean` — a $P_4$-free graph on at least $2$ vertices cannot have both $G$ and $\overline{G}$ connected.
4. Since $G$ is connected on $n \ge 2$ vertices, $G$ has an edge, giving $\mathrm{path}(G) \ge 2$; and $\overline{G}$ is disconnected, so no single path can cover all vertices of $\overline{G}$, giving $p(\overline{G}) \ge 2$.
5. Hence $\mathrm{path}(G) \cdot p(\overline{G}) \ge 2 \cdot 2 = 4$.

The proof uses **0 `sorry`** and only the three standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Repository Structure

- `Challenge.lean` — Statement-only surface (`SimpleGraph.IsPathCover`, `SimpleGraph.pathCoverNumber`, `SimpleGraph.isInducedPath`, `SimpleGraph.path`, and `WrittenOnTheWallII.GraphConjecture137.conjecture137`) matching `FormalConjecturesForMathlib` verbatim.
- `GraphConjecture137.lean` — Complete, self-contained 275-line proof via Seinsche's theorem.
- `Solution.lean` — Re-exports `GraphConjecture137` for `lake comparator`.
- `comparator.json` — Comparator specification checking both the theorem and all four definitions against `Challenge.lean`.
- `formalization.yaml` — Palomar v0.4 metadata.

## Lean Version & Build Instructions

- **Toolchain:** `leanprover/lean4:v4.37.1` (matching `PalomarRegistry/PalomarTemplate`, with `mathlib` `v4.37.1`; originally proved and verified on `v4.34.1` in `google-deepmind/formal-conjectures#10818`).

```bash
lake exe cache get
lake build
```

To run the full Palomar comparator check on Linux (with `bwrap` installed):

```bash
./scripts/verify-comparator.sh
```
