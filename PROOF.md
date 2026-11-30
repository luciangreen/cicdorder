# Proof: cicdorder

## Specification

`run(Stages, O)`. The dependency graph is acyclic. O is the lexicographically least topological order: at each step, the alphabetically least stage whose dependencies have all been placed comes next.

## Proof

**Termination.** Each `kahn/3` step removes one stage. Because the graph is acyclic, some stage is always ready, so the Ready list is never empty.

**Correctness.** A stage is placed only when all its dependencies are in Done, which gives the `deps_first` property. Every stage is eventually placed, so O is a permutation of the stages. At each step the least ready stage is chosen, which by induction gives the lexicographically least topological order. The `lexicographically_least` lemma recomputes the ready set at each prefix.

**Determinism.** msort picks a unique minimum, and the cut after `select/3` commits.

## Lemmas (machine-checked on all 200 pairs)

- `deps_first`
- `permutation_of_stages`
- `lexicographically_least`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
