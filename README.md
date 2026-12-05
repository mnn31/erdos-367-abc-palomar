# Erdős Problem 367: the abc upper bound r/(r-1) for two consecutive integers

Assuming the abc conjecture, `B_r(n) B_r(n+1) / n^{1+ε} → 0` for every `r ≥ 2` and `ε > 1/(r-1)`,
where `B_r` is the r-full part. Known in substance (de Weger and van de Woestijne 1999; Shorey and
Tijdeman); formalized here in Lean 4 with Mathlib. The matching lower bounds are in
[erdos-367-palomar](https://github.com/mnn31/erdos-367-palomar).

`Challenge.lean` has the statement, `Solution.lean` the proof.

```bash
lake exe cache get
lake build
```

Apache 2.0, see `LICENSE`.
