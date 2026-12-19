# PC-7051: Counterexample to Essential Spectral Gaps for Geometric Scattering Systems with Uniformly Hyperbolic Trapped Sets

> **Scope Clarification and Corrected Problem Formulation (Partial Result):** This construction is a **partial result / clarification of the posted problem statement**, not a refutation of Zworski's Conjecture 3 for operators (3.21) in its intended asymptotically hyperbolic or obstacle scattering settings. Specifically, the $O(h^6)$-width resonances arise via quantum confinement along the unbounded-curvature rapidly expanding end where $-h^2 \Delta_g$ is not uniformly semiclassical and the Section 5 quasimodes escape every compact set. The violated implicit hypothesis is **uniform semiclassical control of the ends** (such as bounded geometry / bounded sectional curvature at infinity, or a semiclassical non-trapping outgoing resolvent estimate on the exterior ends). A corrected formulation excluding such quantum-confinement ends must add an explicit end-control hypothesis. Note that bounded geometry or uniformly bounded curvature on the ends does **not** by itself imply an outgoing non-trapping resolvent estimate (for example, a flat cylindrical end has zero curvature yet traps geodesics). As a **separate, alternative hypothesis** directly governing the exterior ends, one may assume that for the semiclassical reference operator $P_{\mathrm{ext}}(h) = -h^2 \Delta_{g_{\mathrm{ext}}}$ on the exterior end(s) (outside a fixed compact neighborhood $U$ of $K_E$), the meromorphically continued cutoff resolvent satisfies the outgoing polynomial bound $\|\chi (P_{\mathrm{ext}}(h) - z)^{-1} \chi\|_{L^2 \to L^2} \le C h^{-N}$ (or the non-trapping bound $C h^{-1}$ on the real axis) for every cutoff $\chi \in C_c^\infty(M \setminus U)$ (or weighted space $\langle r \rangle^{-s} L^2 \to \langle r \rangle^{s} L^2$), uniformly for $z \in [E - \delta, E + \delta] - i[0, \gamma_0 h]$ and $0 < h < h_0$.

Partial-result counterexample and problem-statement clarification (under the posted hypotheses alone, without bounded-geometry or non-trapping end hypotheses), with exact rational verification script and Lean 4.35.0 companion formalization for **PC-7051** (*Zworski's conjecture on essential spectral gaps for scattering systems with hyperbolic trapped sets*).

## Main Result & Scope

**No** under the geometric-Laplacian hypotheses alone stated in `PC-7051`. There exists a **single fixed** smooth, complete, connected Riemannian surface $(M, g)$ ($P(h) = -h^2\Delta_g$, $V = 0$) such that (`PROOF.md` §§1–5):

1. **Euclidean exterior, compact black-box resolvent, and effective meromorphic continuation**: One end of $(M, g)$ is isometric to the exact Euclidean plane exterior $\mathbb R^2 \setminus B(0, R_0)$, the interior/left restriction $\mathbf{1}_{B(0, R_0)}(P(h) + i)^{-1}$ is compact on $L^2(M, d\operatorname{Vol}_g)$ for every $h > 0$, and exterior complex scaling provides an effective Fredholm differential realization and meromorphic continuation of $\chi(P(h) - z)^{-1}\chi$ from $\operatorname{Im} z > 0$ across $(0, \infty)$ whose poles $\operatorname{Res}(P(h))$ are all detected by a fixed compact cutoff $\chi$ supported near the waist.
2. **Regular energy and compact uniformly hyperbolic trapped set**: Every energy $E > 0$ is a regular value of $p(x, \xi) = |\xi|_g^2$, and the entire two-sided trapped set $K_E \subset p^{-1}(E)$ is compact and uniformly hyperbolic, consisting solely of the two orientations of the waist circle $r = 0$ with transverse expansion/contraction rates $\pm\sqrt{8E}$.
3. **Failure of any $O(h)$ resonance-free strip**: For every fixed $E > 0$ and every integer $n \ge 2$, at $h_n = \sqrt{E}/n$ the operator $P(h_n)$ possesses an actual resonance pole $Z_n \in \operatorname{Res}(P(h_n))$ satisfying
   $$|Z_n - E| \le \frac{16 E}{n^6}, \qquad 0 < -\frac{\operatorname{Im} Z_n}{h_n} \le \frac{16\sqrt{E}}{n^5}.$$
   Consequently, no triple $(\delta, \gamma, h_0) \in (0, \infty)^3$ can satisfy $\operatorname{Res}(P(h)) \cap ([E - \delta, E + \delta] - i(0, h\gamma]) = \varnothing$ for all $0 < h < h_0$ (`Plateau.no_uniform_gap`).

**Scope note.** This settles the general geometric-Laplacian formulation explicitly included in `PC-7051` ("or a geometric Laplacian in a setting with effective meromorphic continuation ... under these hypotheses alone") because the second classically nontrapping end of $(M, g)$ has unbounded negative curvature ($K(r) \to -\infty$) and super-polynomial local state growth. It leaves open the narrower conjecture restricted to metrics Euclidean outside a compact subset of $M$, standard asymptotically hyperbolic ends, and exterior strictly convex obstacle scattering (compare Zworski `arXiv:1609.03550`, §3.2, Eq. (3.20) and Conjecture 3).

## Repository Contents & Verification Scope

- [`PROOF.md`](PROOF.md): Complete self-contained mathematical proof (§§1–5).
- [`PC7051.lean`](PC7051.lean): Auxiliary Lean 4.35.0 / Mathlib formalization of 7 supporting complex-analytic plateau-matching and quantifier-contradiction theorems (`matching_identity`, `trig_circle`, `boundary`, `matching_zero`, `plateau_mode`, `in_strip`, `no_uniform_gap`), verified with `-DwarningAsError=true` and standard axioms `[propext, Classical.choice, Quot.sound]` only.
- [`verify_pc7051.py`](verify_pc7051.py): Pure Python standard-library exact rational verifier checking the waist hyperbolic linearization, conjugated Schrödinger potential identities, transfer-matrix determinant and complex circle bounds, and strip-violation inequalities.
- [`check_lean.sh`](check_lean.sh), [`lakefile.toml`](lakefile.toml), [`lean-toolchain`](lean-toolchain), [`lake-manifest.json`](lake-manifest.json): Portable Lean 4.35.0 build configuration.
- [`outputs/verification_output.txt`](outputs/verification_output.txt): Recorded verification output.
- [`AI_TRAJECTORY.md`](AI_TRAJECTORY.md) & [`trace/session_trace.jsonl`](trace/session_trace.jsonl): Chronological session overview and redacted UTC event trajectory.
- [`SHA256SUMS.txt`](SHA256SUMS.txt): SHA-256 integrity manifest.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc7051.py
shasum -a 256 -c SHA256SUMS.txt
```
