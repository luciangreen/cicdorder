# cicdorder

Deterministic topological ordering of CI/CD stages

Orders pipeline stages `s(Name, Deps)` so that every stage runs after its dependencies. When several stages are ready, it picks the alphabetically first, so builds are reproducible. This is Kahn's algorithm.

Based on: Lucian CI/CD (luciancicd, luciancicd2)

## Usage

```prolog
?- consult('cicdorder.pl').

?- run([s(build,[])], Out).
Out = [build].

?- run([s(test,[build]),s(build,[])], Out).
Out = [build,test].

?- run([s(b,[]),s(a,[])], Out).
Out = [a,b].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `cicdorder.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
