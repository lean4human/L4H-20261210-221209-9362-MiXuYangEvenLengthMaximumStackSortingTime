import Mathlib

def wishpool_target_prop : Prop :=
  let monotoneStack : List Nat → Bool := fun stack =>
    let adjacent := stack.zip (stack.drop 1)
    adjacent.all (fun pair => decide (pair.1 < pair.2)) ||
      adjacent.all (fun pair => decide (pair.2 < pair.1))
  let push : Nat → List Nat → List Nat × List Nat := fun x stack =>
    List.rec (motive := fun _ => List Nat × List Nat)
      ([], [x])
      (fun top rest afterPop =>
        let proposed := x :: top :: rest
        if monotoneStack proposed then ([], proposed)
        else (top :: afterPop.1, afterPop.2))
      stack
  let t : List Nat → List Nat := fun input =>
    let result := input.foldl
      (fun state x =>
        let next := push x state.2
        (state.1 ++ next.1, next.2))
      (([], []) : List Nat × List Nat)
    result.1 ++ result.2
  ∀ n : Nat, 4 ≤ n → n % 2 = 0 →
    let identity := List.range' 1 n
    let hits : List Nat → Nat → Prop := fun pi j =>
      Nat.rec (motive := fun _ => List Nat) pi (fun _ current => t current) j =
        identity
    (∀ pi : List Nat, pi.Perm identity →
      ∃ j : Nat, j ≤ 2 * n - 4 ∧ hits pi j) ∧
    (∃ pi : List Nat, pi.Perm identity ∧ hits pi (2 * n - 4) ∧
      (∀ j : Nat, j < 2 * n - 4 → ¬ hits pi j))
