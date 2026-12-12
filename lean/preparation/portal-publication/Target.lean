import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    let Coordinates := Fin n → ℝ
    let Phase := Coordinates × Coordinates
    let companion (w : Coordinates) : Matrix (Fin n) (Fin n) ℝ :=
      fun i j =>
        if j.val = 0 then -w i
        else if j.val = i.val + 1 then 1
        else 0
    let inverseMetric (w : Coordinates) : Matrix (Fin n) (Fin n) ℝ :=
      fun i j =>
        if i.val + j.val + 1 < n then 0
        else if i.val + j.val + 1 = n then 1
        else if h : i.val + j.val - n < n then w ⟨i.val + j.val - n, h⟩
        else 0
    let adjugateCoefficient (w : Coordinates) (k : Fin n) :
        Matrix (Fin n) (Fin n) ℝ :=
      companion w ^ k.val +
        ∑ j : Fin n, if j.val < k.val then
          w j • companion w ^ (k.val - (j.val + 1))
        else 0
    let momentum (x : Phase) : Coordinates :=
      fun k =>
        let quadraticMatrix := adjugateCoefficient x.1 k * inverseMetric x.1
        (1 / 2 : ℝ) * ∑ i : Fin n, ∑ j : Fin n,
          x.2 i * quadraticMatrix i j * x.2 j
    let weightedIntegral (a : Coordinates) (y : Phase) : ℝ :=
      ∑ i : Fin n, a i * momentum y i
    ∀ x : Phase,
      let derivative := fderiv ℝ momentum x
      let rank := Module.finrank ℝ (LinearMap.range derivative.toLinearMap)
      rank < n →
        let m := n - rank
        let Normal := (Fin m → ℝ) × (Fin m → ℝ)
        let coordinate (v : Fin m → ℝ) (i : ℕ) : ℝ :=
          if h : i < m then v ⟨i, h⟩ else 0
        let zeroDifferential (a : Coordinates) : Prop :=
          ∀ v : Phase, ∑ i : Fin n, a i * derivative v i = 0
        ∃ elliptic hyperbolic focus : ℕ,
          elliptic + hyperbolic + 2 * focus = m ∧
          ∃ lift : Normal →ₗ[ℝ] Phase,
            (∀ u : Normal, derivative (lift u) = 0) ∧
            (∀ u v : Normal,
              (∑ i : Fin n,
                ((lift u).1 i * (lift v).2 i - (lift u).2 i * (lift v).1 i)) =
              ∑ i : Fin m, (u.1 i * v.2 i - u.2 i * v.1 i)) ∧
            Set.range (fun (a : {a : Coordinates // zeroDifferential a}) (u : Normal) =>
              (1 / 2 : ℝ) *
                ((fderiv ℝ (fun y : Phase => fderiv ℝ (weightedIntegral a.val) y) x)
                  (lift u)) (lift u)) =
              Set.range (fun (c : Fin m → ℝ) (u : Normal) =>
                let q := coordinate u.1
                let p := coordinate u.2
                let coefficient := coordinate c
                (∑ i : Fin elliptic,
                  coefficient i.val * (q i.val ^ 2 + p i.val ^ 2)) +
                (∑ i : Fin hyperbolic,
                  let j := elliptic + i.val
                  coefficient j * (q j * p j)) +
                ∑ i : Fin focus,
                  let j := elliptic + hyperbolic + 2 * i.val
                  let k := j + 1
                  coefficient j * (q j * p j + q k * p k) +
                    coefficient k * (q j * p k - q k * p j))
