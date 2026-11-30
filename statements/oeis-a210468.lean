import Mathlib

/-!
# OEIS A210468: rational Collatz problem starting at 1/(2n+1)

Source: https://oeis.org/A210468
Credit: @V-Moscarda

A210468(n) is the number of steps to reach the end of the cycle in the following variant of
the `3x+1` problem on rationals: start with `1/(2n+1)`; if the numerator is even, divide by 2,
otherwise multiply by 3 and add 1. The entry asks: "Do we always reach the end of a cycle with
a rational number? It is conjectured that the answer is yes." We state that conjecture: for
every `n`, the trajectory of `1/(2n+1)` under the map is eventually periodic, i.e. some value
repeats (reaching a value already in the trajectory is exactly "reaching the end of the cycle"
in the entry's example `1/7 -> 10/7 -> ... -> 20/7`, where `20/7` is the last term because
`20/7 -> 10/7` is already in the trajectory).

Conventions: the map acts on `ℚ` and the numerator is that of the reduced fraction
(`Rat.num`), matching `Numerator` in the Mathematica program of the entry. We verified the
step counts of that program against the b-file data for `n = 1..20` with exact rational
arithmetic (the entry's `a(0) = 0` is a hardcoded convention in the program; the trajectory of
`1` is the cycle `1 -> 4 -> 2 -> 1`, so the eventual-periodicity claim below holds for `n = 0`
as well). The companion entry A210471 states the same conjecture with the initial value
counted (`A210471(n) = A210468(n) + 1` per the source).
-/

namespace OMA.S_oeis_a210468

/-- One step of the rational `3x+1` map: halve if the numerator is even, else `3x + 1`. -/
def T (x : ℚ) : ℚ := if Even x.num then x / 2 else 3 * x + 1

theorem main : ∀ n : ℕ, ∃ i j : ℕ, i < j ∧
    T^[i] (1 / (2 * n + 1 : ℚ)) = T^[j] (1 / (2 * n + 1 : ℚ)) := by
  sorry

end OMA.S_oeis_a210468
