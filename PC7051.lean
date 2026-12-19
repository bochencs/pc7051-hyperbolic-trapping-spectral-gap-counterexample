import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
The plateau matching problem for a radial outgoing mode.
The coordinate t is the phase across the plateau minus π.
The analytic input consists of the two scaled boundary ratios A and B.
-/

open Metric
namespace Plateau

noncomputable def determinant (A B : ℂ → ℂ) (t : ℂ) : ℂ :=
  (1 + A t * B t) * Complex.sin t + (A t - B t) * Complex.cos t

theorem matching_identity (a b k w : ℂ) (hk : k ≠ 0) :
    k * ((a * Complex.cos w + Complex.sin w / k) -
        b * (Complex.cos w - k * a * Complex.sin w)) =
    (1 + k * a * (k * b)) * Complex.sin w + (k * a - k * b) * Complex.cos w := by
  field_simp
  ring

theorem trig_circle {t : ℂ} (ht : ‖t‖ = 1 / 2) :
    2 / 5 ≤ ‖Complex.sin t‖ ∧ ‖Complex.cos t‖ ≤ 2 := by
  have hu : ‖t‖ ≤ 1 := by linarith
  have hs := Complex.sin_bound hu
  have hc := Complex.cos_bound hu
  have hp := norm_sub_norm_le t (t ^ 3 / 6)
  have hq := norm_sub_le (1 : ℂ) (t ^ 2 / 2)
  norm_num [norm_div, norm_pow, ht] at hp hq hs hc
  constructor
  · have h := norm_sub_norm_le (t - t ^ 3 / 6) (Complex.sin t)
    rw [norm_sub_rev _ (Complex.sin t)] at h
    linarith
  · linarith [norm_sub_norm_le (Complex.cos t) (1 - t ^ 2 / 2)]

theorem boundary {A B : ℂ → ℂ} {t : ℂ} (ht : ‖t‖ = 1 / 2)
    (ha : ‖A t‖ ≤ 1 / 32) (hb : ‖B t‖ ≤ 1 / 32) :
    1 / 4 ≤ ‖determinant A B t‖ := by
  obtain ⟨hs, hc⟩ := trig_circle ht
  have hab : ‖A t * B t‖ ≤ 1 / 32 * (1 / 32) := by
    rw [norm_mul]
    exact mul_le_mul ha hb (norm_nonneg _) (by norm_num)
  have hbase : 1 - 1 / 32 * (1 / 32) ≤ ‖1 + A t * B t‖ := by
    have h := norm_sub_norm_le (1 : ℂ) (-(A t * B t))
    rw [norm_one, norm_neg, sub_neg_eq_add] at h
    linarith
  have hmain := mul_le_mul hbase hs (by norm_num) (norm_nonneg _)
  have herr := mul_le_mul ((norm_sub_le _ _).trans (add_le_add ha hb)) hc
    (norm_nonneg _) (by norm_num)
  have h := norm_sub_norm_le ((1 + A t * B t) * Complex.sin t)
    (-((A t - B t) * Complex.cos t))
  rw [norm_neg, sub_neg_eq_add, norm_mul, norm_mul (A t - B t)] at h
  unfold determinant
  linarith

/-- The inverse of a nonvanishing matching determinant would violate the
maximum modulus principle at the centre. -/
theorem matching_zero {A B : ℂ → ℂ}
    (da : DifferentiableOn ℂ A (closedBall 0 (1 / 2)))
    (db : DifferentiableOn ℂ B (closedBall 0 (1 / 2)))
    (small : ∀ t : ℂ, ‖t‖ ≤ 1 / 2 → ‖A t‖ ≤ 1 / 32 ∧ ‖B t‖ ≤ 1 / 32) :
    ∃ t : ℂ, ‖t‖ ≤ 1 / 2 ∧ determinant A B t = 0 := by
  have hdiff : DifferentiableOn ℂ (determinant A B) (closure (ball 0 (1 / 2))) := by
    rw [closure_ball _ (by norm_num)]
    exact ((differentiableOn_const _).add (da.mul db)).mul
      Complex.differentiable_sin.differentiableOn |>.add
        ((da.sub db).mul Complex.differentiable_cos.differentiableOn)
  by_contra contra
  have nz : ∀ t ∈ closure (ball (0 : ℂ) (1 / 2)), determinant A B t ≠ 0 := by
    intro t ht h
    rw [closure_ball _ (by norm_num), mem_closedBall, dist_zero_right] at ht
    exact contra ⟨t, ht, h⟩
  have hbound : ∀ t ∈ frontier (ball (0 : ℂ) (1 / 2)), ‖(determinant A B)⁻¹ t‖ ≤ 4 := by
    intro t ht
    rw [frontier_ball _ (by norm_num), mem_sphere, dist_zero_right] at ht
    obtain ⟨ha, hb⟩ := small t ht.le
    have h := boundary ht ha hb
    rw [Pi.inv_apply, norm_inv]
    have h' : 0 < ‖determinant A B t‖ := by linarith
    exact (inv_le_inv₀ h' (by norm_num : (0 : ℝ) < 1 / 4)).mpr h |>.trans (by norm_num)
  have h0 : (0 : ℂ) ∈ closure (ball (0 : ℂ) (1 / 2)) :=
    subset_closure (mem_ball_self (by norm_num))
  have hmax := Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball
    (hdiff.diffContOnCl.inv nz) hbound h0
  rw [Pi.inv_apply, norm_inv] at hmax
  have pos : 0 < ‖determinant A B 0‖ := norm_pos_iff.mpr (nz 0 h0)
  have low : (1 : ℝ) / 4 ≤ ‖determinant A B 0‖ :=
    (inv_le_inv₀ pos (by norm_num : (0 : ℝ) < 1 / 4)).mp (by norm_num; exact hmax)
  obtain ⟨ha, hb⟩ := small 0 (by norm_num)
  simp only [determinant, Complex.sin_zero, Complex.cos_zero, mul_zero,
    zero_add, mul_one] at low
  linarith [norm_sub_le (A 0) (B 0)]

/-- Translation to a nonzero plateau frequency and exact boundary matching. -/
theorem plateau_mode (D : ℝ) (hD : 0 < D) (a b : ℂ → ℂ)
    (k : ℂ → ℂ) (hk : ∀ t : ℂ, k t = (t + Real.pi) / D)
    (da : DifferentiableOn ℂ (fun t => k t * a t) (closedBall 0 (1 / 2)))
    (db : DifferentiableOn ℂ (fun t => k t * b t) (closedBall 0 (1 / 2)))
    (small : ∀ t : ℂ, ‖t‖ ≤ 1 / 2 →
      ‖k t * a t‖ ≤ 1 / 32 ∧ ‖k t * b t‖ ≤ 1 / 32) :
    ∃ t : ℂ, ‖t‖ ≤ 1 / 2 ∧ k t ≠ 0 ∧ ‖k t ^ 2‖ ≤ 16 / D ^ 2 ∧
      a t * Complex.cos (t + Real.pi) + Complex.sin (t + Real.pi) / k t =
      b t * (Complex.cos (t + Real.pi) - k t * a t * Complex.sin (t + Real.pi)) := by
  obtain ⟨t, ht, hz⟩ := matching_zero da db small
  have hpi : ‖(Real.pi : ℂ)‖ = Real.pi := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos Real.pi_pos]
  have hne : k t ≠ 0 := by
    rw [hk]
    refine div_ne_zero ?_ (Complex.ofReal_ne_zero.mpr hD.ne')
    intro he
    rw [eq_neg_of_add_eq_zero_left he, norm_neg, hpi] at ht
    linarith [Real.pi_gt_three]
  refine ⟨t, ht, hne, ?_, ?_⟩
  · rw [hk, norm_pow, norm_div, div_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hD]
    have hlt : ‖t + Real.pi‖ ≤ 4 := by
      linarith [norm_add_le t (Real.pi : ℂ), Real.pi_lt_d2]
    exact div_le_div_of_nonneg_right (by nlinarith [norm_nonneg (t + (Real.pi : ℂ))])
      (sq_nonneg D)
  · apply sub_eq_zero.mp
    apply (mul_right_inj' hne).mp
    rw [mul_zero, matching_identity _ _ _ _ hne, Complex.sin_add_pi, Complex.cos_add_pi]
    simp only [determinant] at hz
    linear_combination -hz

/-- A pole localized at n² with bounded error defeats every fixed proposed
strip, after the scale change h = 1/n at energy one. -/
theorem in_strip (n δ γ h₀ : ℝ) (z : ℂ) (hn : 1 ≤ n)
    (hd : 16 / n < δ) (hg : 16 / n < γ) (hh : 1 / n < h₀)
    (loc : ‖z - (n : ℂ) ^ 2‖ ≤ 16) (lower : z.im < 0) :
    0 < 1 / n ∧ 1 / n < h₀ ∧
    |(z / (n : ℂ) ^ 2).re - 1| < δ ∧
    -(1 / n) * γ < (z / (n : ℂ) ^ 2).im ∧ (z / (n : ℂ) ^ 2).im < 0 := by
  have hn' : 0 < n := by linarith
  have hu := (Complex.abs_re_le_norm _).trans loc
  have hv := (Complex.abs_im_le_norm _).trans loc
  rw [← Complex.ofReal_pow, Complex.sub_re, Complex.ofReal_re] at hu
  rw [← Complex.ofReal_pow, Complex.sub_im, Complex.ofReal_im, sub_zero] at hv
  rw [← Complex.ofReal_pow, Complex.div_ofReal_re, Complex.div_ofReal_im]
  refine ⟨by positivity, hh, ?_, ?_, div_neg_of_neg_of_pos lower (by positivity)⟩
  · rw [div_sub_one (by positivity : n ^ 2 ≠ 0), abs_div, abs_of_pos (by positivity : 0 < n ^ 2)]
    exact lt_of_le_of_lt (div_le_div₀ (by norm_num) hu (by positivity) (by nlinarith)) hd
  · rw [lt_div_iff₀ (by positivity : 0 < n ^ 2)]
    have h := (div_lt_iff₀ hn').mp hg
    have he : -(1 / n) * γ * n ^ 2 = -(γ * n) := by field_simp
    rw [he]
    linarith [(abs_le.mp hv).1]


/-- For any proposed positive strip parameters, a localized pole sequence
and the rescaling rule force a pole inside the proposed strip. -/
theorem no_uniform_gap (poles : ℝ → Set ℂ)
    (sequence : ∀ n : ℕ, 2 ≤ n → ∃ z : ℂ,
      ‖z - (n : ℂ) ^ 2‖ ≤ 16 ∧ z.im < 0 ∧ z / (n : ℂ) ^ 2 ∈ poles (1 / n))
    (δ γ h₀ : ℝ) (d : 0 < δ) (g : 0 < γ) (h : 0 < h₀) :
    ∃ h' : ℝ, 0 < h' ∧ h' < h₀ ∧ ∃ Z ∈ poles h',
      |Z.re - 1| < δ ∧ -h' * γ < Z.im ∧ Z.im < 0 := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max 2 (max (16 / δ) (max (16 / γ) (1 / h₀))))
  obtain ⟨hn2, hrest⟩ := max_lt_iff.mp hn
  obtain ⟨hd, hrest'⟩ := max_lt_iff.mp hrest
  obtain ⟨hg, hh⟩ := max_lt_iff.mp hrest'
  have hp : (0 : ℝ) < n := by linarith
  obtain ⟨z, hz, hz', mem⟩ := sequence n (by exact_mod_cast hn2.le)
  have hb := in_strip (n : ℝ) δ γ h₀ z (by linarith)
    ((div_lt_iff₀ hp).mpr (by rw [mul_comm]; exact (div_lt_iff₀ d).mp hd))
    ((div_lt_iff₀ hp).mpr (by rw [mul_comm]; exact (div_lt_iff₀ g).mp hg))
    ((div_lt_iff₀ hp).mpr (by rw [mul_comm]; exact (div_lt_iff₀ h).mp hh))
    (by simpa using hz) hz'
  exact ⟨1 / n, hb.1, hb.2.1, _, mem, by simpa using hb.2.2⟩

#print axioms no_uniform_gap
#print axioms matching_identity
#print axioms trig_circle
#print axioms boundary
#print axioms matching_zero
#print axioms plateau_mode
#print axioms in_strip
end Plateau
