# A geometric scattering surface with hyperbolic trapping and arbitrarily small resonance widths

> **Scope Clarification and Corrected Problem Formulation (Partial Result):** This construction is a **partial result / clarification of the posted problem statement**, not a refutation of Zworski's Conjecture 3 for operators (3.21) in its intended asymptotically hyperbolic or obstacle scattering settings. Specifically, the $O(h^6)$-width resonances arise via quantum confinement along the unbounded-curvature rapidly expanding end where $-h^2 \Delta_g$ is not uniformly semiclassical and the Section 5 quasimodes escape every compact set. The violated implicit hypothesis is **uniform semiclassical control of the ends** (such as bounded geometry / bounded sectional curvature at infinity, or a semiclassical non-trapping outgoing resolvent estimate on the exterior ends). A corrected formulation excluding such quantum-confinement ends must add an explicit end-control hypothesis. Note that bounded geometry or uniformly bounded curvature on the ends does **not** by itself imply an outgoing non-trapping resolvent estimate (for example, a flat cylindrical end has zero curvature yet traps geodesics). As a **separate, alternative hypothesis** directly governing the exterior ends, one may assume that for the semiclassical reference operator $P_{\mathrm{ext}}(h) = -h^2 \Delta_{g_{\mathrm{ext}}}$ on the exterior end(s) (outside a fixed compact neighborhood $U$ of $K_E$), the meromorphically continued cutoff resolvent satisfies the outgoing polynomial bound $\|\chi (P_{\mathrm{ext}}(h) - z)^{-1} \chi\|_{L^2 \to L^2} \le C h^{-N}$ (or the non-trapping bound $C h^{-1}$ on the real axis) for every cutoff $\chi \in C_c^\infty(M \setminus U)$ (or weighted space $\langle r \rangle^{-s} L^2 \to \langle r \rangle^{s} L^2$), uniformly for $z \in [E - \delta, E + \delta] - i[0, \gamma_0 h]$ and $0 < h < h_0$.

## Statement and scope

The answer to the question **under the stated hypotheses alone** is negative. We use the geometric Laplacian alternative in the question. We construct a fixed smooth, connected, complete surface without boundary. It has one exactly Euclidean scattering end and a second, rapidly expanding end. The cutoff resolvent has an effective meromorphic continuation, realized by a differential operator with discrete spectrum in a sector across the positive axis. At each positive energy the trapped set consists of two hyperbolic closed trajectories. Nevertheless, for every fixed energy \(E>0\) there are \(h_n\to0\) and poles \(Z_n\) with
\[
  \operatorname{Re}Z_n\to E,\qquad
  0<-\operatorname{Im}Z_n=o(h_n).
\]

The distinction between assumptions on the ends matters. Our **second** end has unbounded curvature and is neither Euclidean nor asymptotically hyperbolic. The result leaves open the version restricted to the usual geometries at every end. In particular this is no refutation of a gap conjecture restricted to compact perturbations of Euclidean space. We use the criterion of effectiveness described in Zworski, *Mathematical study of scattering resonances*, arXiv:1609.03550, §§2.6 and 3.1. We identify the poles with discrete eigenvalues of a non-self-adjoint Fredholm differential realization. No assumption on the high-energy rate of escape at infinity is part of the geometric alternative in the question.

Here is the mechanism. In the coordinate in which the radial volume density is removed, the geometry itself supplies a potential. On the expanding end we prescribe this potential on increasingly long intervals. At the energy of such an interval, one boundary condition is controlled by coercivity on the remaining end. The other is given by outgoing data from the already specified part of the surface. The length can be chosen after inspecting just these outgoing data. This order of construction gives poles of a single metric.

## 1. Geometry and the reduced operator

Write \(M=\mathbb R_r\times (\mathbb R/2\pi\mathbb Z)_\varphi\) and
\[
   g=dr^2+f(r)^2d\varphi^2,\qquad f=y^2>0,\qquad q=y''/y.
\]
For \(r\ge0\), take \(f(0)=1\) and \(f'=(1-\eta)\sinh(2r)+\eta\), where \(\eta\) is a smooth increasing cutoff from 0 to 1 on \([1,2]\), constant outside. Thus \(y=\cosh r\) near zero and \(f=r+c\) for \(r\ge2\), with \(c=f(2)-2\). The latter region is a Euclidean exterior. There
\[
     q(r)=-1/(4(r+c)^2).
\]
For \(r\le0\) prescribe a smooth real \(q\ge1\), equal to 1 near zero, tending to \(+∞\) as \(r\to-∞\). Section 4 specifies it more precisely. Solve \(y''=qy\) with data \(y(0)=1,y'(0)=0\). In the variable \(-r\) the solution starts positive and strictly convex, so stays positive with strictly positive derivative away from zero. It exists on all finite intervals by linearity. Thus \(f\) decreases strictly up to zero and increases strictly thereafter, with nonzero derivative on both open half-lines and limit \(+∞\) at both ends. The metric is smooth and complete since escape in either radial direction costs infinite length and closed bounded radial slabs are compact. The curvature \(-f''/f=-2q-2(y'/y)^2\) tends to \(-∞\) at the left end.

The classical Hamiltonian in canonical variables is
\[
 p=\xi^2+\ell^2/f(r)^2,\qquad
 \dot r=2\xi,\quad \dot\xi=2\ell^2 f'/f^3,\quad
 \dot\varphi=2\ell/f^2,\quad \dot\ell=0 .
\]
Every \(E>0\) is regular since the momentum is nonzero. For \(r>0\) a ray with \(\xi\ge0\) escapes forward toward \(+∞\). Indeed the radial momentum is nondecreasing there, and if initially zero its derivative is positive. With \(\xi<0\) the ray escapes in backward time. On the left the signs reverse. A ray crossing zero with nonzero radial momentum immediately enters one of these regions. Hence
\[
 K_E=\{r=\xi=0,\ \ell=\pm\sqrt E\}.
\]
Along either orbit the tangent space of the energy surface is given by \(d\ell=0\). The angle direction is the flow direction. Its first variation is constant, and the radial variational equation has matrix
\[
    \begin{pmatrix}0&2\\4E&0\end{pmatrix}
\]
since \(f''(0)=2\). The two eigenlines, with slopes \(\pm\sqrt{2E}\), have exact rates \(\pm\sqrt{8E}\). This is uniform hyperbolicity on the full trapped set.

Multiplication by \(y\) is unitary from the geometric square-integrable functions to those with measure \(dr\,d\varphi\). Direct differentiation gives
\[
   H=y(-\Delta_g)y^{-1}
      =-\partial_r^2-f^{-2}\partial_\varphi^2+q .
\]
Here and below we use the Friedrichs realization, which is the standard Laplacian on this complete manifold. Its form domain \(\mathcal V\) after conjugation is the completion of compactly supported smooth functions for the norm squared
\[
  \int \left(|u_r|^2+f^{-2}|u_\varphi|^2+(1+q_+)|u|^2\right)\,dr\,d\varphi,
  \qquad q_+=\max(q,0).
\]
Indeed \(q\) is bounded below and the formula follows by integration by parts. On every bounded slab this norm controls the usual first Sobolev norm. On the left the tail mass of a bounded set in \(\mathcal V\) goes uniformly to zero by \(q\to+∞\). In particular restriction to any left half-cylinder is compact into square-integrable functions. To see the local compactness directly, multiply by a smooth radial cutoff equal to one on a given bounded slab and supported in a larger one. Periodize in the larger interval. The sum of the squared Fourier coefficients at frequencies of length greater than \(N\) is bounded by \(N^{-2}\) times the squared gradient norm, while the remaining frequencies form a finite-dimensional space. This proves compactness on the slab and the tail estimate yields the assertion. Classically this end is an escape region. Quantum mechanically the radial potential \(q\) confines even the constant angular mode at that end.

The right end furnishes a genuine scattering channel at every positive energy. For \(k>0\), take the normalized constant angular factor and radial part \(N^{-1/2}\zeta((r-N)/N)e^{ikr}\), where \(\zeta\) is smooth, supported inside \((0,1)\), and has square integral one. These normalized functions converge weakly to zero. The norm after applying \(H-k^2\) is \(O_k(N^{-1})\) by direct differentiation and the inverse-square potential on the right. Weyl's criterion places every such \(k^2\) in the essential spectrum.

## 2. Effective continuation for the full surface

We include the Fredholm argument because meromorphy just for the constant angular mode would not suffice. Write \(z\) for spectral energy of \(H\), before multiplication by \(h^2\). Select a radial cutoff of compact support equal to one near the waist. Choose \(R>2\) larger than its support radius. Take a smooth nondecreasing function \(\chi\) which is 0 for \(r\le R\) and 1 for \(r\ge 2R\), obtained by scaling one fixed cutoff. Set
\[
  T_\tau(r)=r+(e^\tau-1)\chi(r)(r+c),\qquad
  a=T_\tau',\qquad F=T_\tau+c\quad (r>R).
\]
For small real \(\tau\) the map is an increasing diffeomorphism. Pulling back by \(u\mapsto a^{1/2}u(T_\tau,\varphi)\) is unitary. The conjugated differential expression on \(r>R\) is
\[
 H_\tau=-a^{-1/2}\partial_r a^{-1}\partial_r a^{-1/2}
              -F^{-2}\partial_\varphi^2-\tfrac14 F^{-2},
\]
with multiplication and differentiation composed in the indicated order. On \(r\le R\) it is unchanged. In particular on \(r\ge2R\) it is \(e^{-2\tau}H\). The expression defines a bounded holomorphic family
\(A_\tau(z)=H_\tau-z:\mathcal V\to\mathcal V^*\)
by weak pairing, for \(|\tau|\) small and all \(z\). Here \(\mathcal V^*\) is the antidual. Indeed \(a\) and \(F/(r+c)\) stay uniformly close to 1, with the square root chosen near 1. After one integration by parts the derivative coefficients are \(a^{-2},F^{-2}\), and the additional terms from differentiating \(a\) have order at most one and compact support. They are compact as maps \(\mathcal V\to\mathcal V^*\), by Rellich on that slab on the factor without a derivative. All smallness thresholds for the leading coefficients can be taken independent of large \(R\) since \((r+c)\chi'\) is uniformly bounded.

Fix \(0<\theta\) small, with \(\tau=i\theta\). We prove that \(A_{i\theta}(z)\) is Fredholm of index zero on
\[
   \Omega=\{z\ne0:-\theta/2<\arg z<\pi/3\}.
\]
Use a smooth multiplier \(e^{i\beta(r)}\) on the **output** of the weak operator, with \(\beta=0\) up to \(2R\), increasing to \(\pi/2+\theta\) by \(3R\) and constant thereafter. This is an isomorphism on the antidual. Derivatives of the multiplier only contribute compact terms as above. The real parts of both multiplied leading coefficients bound the corresponding original form coefficients below by a positive multiple. Up to \(2R\) this follows by closeness to the original coefficients. Beyond \(2R\) the phase is \(\beta-2\theta\in[-2\theta,\pi/2-\theta]\). Far to the right the real part of the multiplied mass term from \(-z\) is \(|z|\sin(\theta+\arg z)>0\), and the remaining potential tends to zero. Far to the left the mass term has real part \(q-\operatorname{Re}z\), which dominates \((1+q_+)/2\) sufficiently far out. On the remaining compact slab all mass coefficients are bounded, so adding a sufficiently large nonnegative compactly supported function positive on that slab gives a coercive form after removal of the compact terms. This addition too is compact from \(\mathcal V\) to \(\mathcal V^*\). It follows that the original operator is Fredholm of index zero.

For clarity, the Hilbert space facts used in this step can be proved as follows. Identify the antidual with the Hilbert space by the Riesz map. A bounded operator whose real quadratic form dominates a positive multiple of the norm squared is bounded below by Cauchy–Schwarz. Its range is closed and its adjoint satisfies the same lower bound, so the range is dense and the operator is invertible. This is the coercive form argument used again in Section 4. After composing with this inverse, adding back the compact terms gives an identity plus a compact operator. Approximate the latter compact term in norm within \(1/2\) by a finite-rank map, by projecting onto the span of a finite net for its image of the unit ball. The identity plus the error is invertible by a Neumann series. After factoring it out one obtains the identity plus a finite-rank operator. Decomposing along the range of the finite-rank part leaves an identity block and a finite square diagonal block. The range is closed and kernel and cokernel have the same finite dimension.

For \(z\) near \(z_*=e^{i\pi/4}\), \(A_0(z)\) is invertible between these spaces. This follows by spectral calculus for the nonnegative \(H\), since the form norm is equivalent to that of \((H+1)^{1/2}\) and \((t+1)/(t-z)\) is bounded on \(t\ge0\). By norm continuity the inverse persists for all sufficiently small complex \(\tau\), shrinking \(\theta\) as needed. For the scaled cutoffs above, the lower order perturbations as well as leading ones are uniformly small as \(\tau\to0\), so the same \(\theta\) works for all large \(R\). We may also fix \(\theta\) **before** choosing any lengths in Section 4. The equivalence of the two norms uses only the fixed bound on the negative part of \(q\), and every perturbed coefficient is on the already fixed right end. The analytic Fredholm theorem gives a meromorphic inverse on \(\Omega\) with finite-rank principal parts. Equivalently, one splits off the finite kernel and cokernel at each point, inverts the complementary block nearby, and uses the determinant of the resulting finite square matrix. More explicitly, choose closed complements at a point of the sector and order the blocks as
\[
  \begin{pmatrix}D&B\\ C&F\end{pmatrix},
  \qquad S=F-CD^{-1}B,
\]
where \(D\) stays invertible in a small neighborhood and \(F\) acts between the kernel and a representative of the cokernel at the given point. Holomorphic block elimination leaves \(D\) and \(S\). Invertibility is equivalent to \(\det S\ne0\). If this determinant is not identically zero, the inverse is meromorphic by the adjugate formula, and only products through the finite-dimensional block contribute to its principal part. The set of points having a neighborhood with this meromorphic alternative is open and relatively closed, since a neighborhood overlapping such a region contains an invertible point. It contains \(z_*\), so it is the whole connected sector.

For real \(\tau\) and \(z\) near \(z_*\) the doubly cut off inverse equals the physical cutoff resolvent by unitarity and identity on the support. Holomorphy in \(\tau\) gives the same equality at \(i\theta\), and meromorphic uniqueness in \(z\) gives the continuation through the positive axis. Increasing \(R\) as needed gives compatible continuations for arbitrary compact supports. The poles are eigenvalues of the fixed differential expression \(H_{i\theta}\) with domain \(\{u\in\mathcal V:H_{i\theta}u\text{ is square-integrable}\}\). This defines a closed realization since the bounded inverse at \(z_*\) maps square-integrable functions into \(\mathcal V\). Indeed, if \(u_j\to u\) and \(H_{i\theta}u_j\to v\) in the ambient Hilbert norm, applying that inverse to the difference \(H_{i\theta}u_j-z_*u_j\) yields convergence in \(\mathcal V\), with \(H_{i\theta}u=v\) weakly. At a Fredholm singularity a kernel exists by index zero and belongs to this domain. A removable singularity of the inverse would give a bounded two-sided inverse there by continuity. Conversely each singularity of the Fredholm inverse is detected by the waist cutoff. In detail, for its leading Laurent coefficient \(B\ne0\) at \(z_0\),
\[
     A_{i\theta}(z_0)B=0,\qquad B A_{i\theta}(z_0)=0 .
\]
Any kernel element vanishing on a full open radial slab is zero, since its angular Fourier coefficients solve scalar regular second-order ordinary differential equations with nonvanishing leading coefficient. The same holds for the adjoint. If a real waist cutoff \(\psi\) gave \(\psi B\psi=0\) on square-integrable inputs, the first identity and uniqueness would imply \(B\psi=0\) there. Duality would then force every element of the range of \(B^*\) to vanish on the slab, and the second identity and adjoint uniqueness give \(B^*=0\), a contradiction. This proves effectiveness without an assumption about the spectral counting function at the other end.

## 3. The outgoing radial solution

In the angularly constant subspace the equation is \(-v''+qv=zv\). We need only the continuation of the outgoing solution near each positive \(z=n^2\). Here is a direct construction. Put \(k=\sqrt z\) with positive real part and \(\rho=r+c\) on the Euclidean end. For \(\arg k\) sufficiently close to 0, define
\[
 v(\rho)=e^{ik\rho}G(\rho),\quad
 G(\rho)=1+\int_{\rho}^{\rho+e^{i\theta}\cdot∞}
    \frac{e^{2ik(t-\rho)}-1}{2ik}\,\frac{-1}{4t^2}G(t)\,dt .
\]
The path is the straight ray in direction \(e^{i\theta}\). On the half-plane \(\operatorname{Re}\rho>0\), the integral is solved by Volterra iteration. The exponential has modulus at most 1 because \(\operatorname{Im}(ke^{i\theta})>0\). The absolute value of the term of order \(j\) is bounded by
\[
 \frac{1}{j!}\left(\frac{1}{4|k|\cos\theta\,\operatorname{Re}\rho}\right)^j ,
\]
by ordering the \(j\) integration variables along the ray. Thus \(G\) is holomorphic in both variables there and \(G=1+O((\operatorname{Re}\rho)^{-1})\) for large positive real part. Differentiating with respect to the starting point along the ray gives
\[
  G'=-\int_{\rho}^{\rho+e^{i\theta}\cdot∞}
     e^{2ik(t-\rho)}\frac{-1}{4t^2}G(t)\,dt .
\]
In particular \(G'=O((\operatorname{Re}\rho)^{-1})\), and a second differentiation gives the desired equation for \(v\). On the real tail for real \(k>0\), the constant flux \(\operatorname{Im}(\bar v v')\) is therefore \(k\). On the distorted tail \(a^{1/2}v(T_{i\theta}(r)+c)\) and its derivative decay exponentially, and substitution gives the distorted equation. For \(\operatorname{Im}k>0\) the undistorted solution also decays exponentially on the real tail.

Extend this solution leftward along the real axis by the differential equation, now writing \(v(r,z)\) in the original coordinate. The solution at any finite point is holomorphic in \(z\) near \(n^2\), by successive integration of the first-order system on finite intervals. Flux is preserved on the whole real axis for real positive \(z\). Consequently \(v'(r,n^2)\ne0\) at every finite point and
\[
       \frac{v(r,z)}{v'(r,z)}
\]
is holomorphic near \(n^2\). The neighborhood may depend on both \(n\) and \(r\).

## 4. Choosing the metric and finding the poles

Use the coordinate \(x=-r\) on the left and write \(Q(x)=q(-x)\). Take \(Q=1\) for \(0\le x\le1\), then increase smoothly to 4 over the next unit interval. Beginning at \(a_2=2\) choose successive plateaux
\[
   Q=n^2\quad\text{on }[a_n,b_n],\qquad b_n=a_n+D_n,\qquad
   a_{n+1}=b_n+1,\qquad n=2,3,\ldots .
\]
On each intervening unit interval use a smooth monotone interpolation to the next value, flat to all orders at the endpoints. For instance use the normalized integral from 0 to the interpolation parameter of the function \(\exp[-1/(s(1-s))]\) on \((0,1)\), extended by zero outside. The lengths \(D_n\ge n^2\) will be fixed inductively. The profile is smooth, tends to infinity and is locally a finite construction. The following uniform estimate is what permits the unknown later lengths.

### The left boundary condition

Put \(z=n^2+\lambda\), \(|\lambda|<1/8\). Use \(s=-r-b_n\ge0\) beyond the left endpoint, and put \(W(s)=Q(b_n+s)-n^2\). Thus \(W\ge0\) and \(W\ge1\) on \([1,+∞)\). Let
\[
    D(u)=\int_0^{+∞}(|u'|^2+W|u|^2)\,ds .
\]
For \(s\in[0,1]\) and \(t\in[1,2]\), the fundamental theorem of calculus and Cauchy–Schwarz give
\[
  |u(s)|^2\le 2|u(t)|^2+4\int_0^2|u'|^2 .
\]
Average in \(t\), then either take \(s=0\) or integrate in \(s\) and include the tail. This gives
\[
   |u(0)|^2\le4D(u),\qquad \int_0^{+∞}|u|^2\le4D(u).
\]
On the first Sobolev space with \(\int W|u|^2<∞\), allowing a free trace at zero, \(D^{1/2}\) is a complete norm by these estimates. Solve
\[
   \int_0^{+∞}\big(u'\overline{w'}+(W-\lambda)u\bar w\big)\,ds
       =\overline{w(0)}
\]
for all test functions in this space. The real part on the diagonal bounds \(D/2\) from below, so Lax–Milgram gives a unique solution with \(D(u)^{1/2}\le4\). It is holomorphic in \(\lambda\) by the Neumann series for the inverse locally. The equation in the interior is the desired radial equation. Integration by parts gives \(-u_s(0)=1\), or radial derivative \(u_r=1\) at \(r=-b_n\). Thus the solution has radial Cauchy data
\[
     (a(\lambda),1),\qquad |a(\lambda)|\le8 .
\]
This bound holds for every choice of the later lengths.

### The right boundary condition and the induction

When the construction has reached \(x=a_n\), the full potential on \(r\ge-a_n\) has already been specified. By Section 3 there exist \(0<\epsilon_n<1/8\) and finite \(B_n\ge1\) such that
\[
  b(\lambda)=\frac{v(-a_n,n^2+\lambda)}{v'(-a_n,n^2+\lambda)}
\]
is holomorphic near \(|\lambda|\le\epsilon_n\) and bounded there by \(B_n\), with denominator nonzero. Shrink \(\epsilon_n\) to stay in the sector of Section 2 and the domain of Section 3. Choose a finite real length \(D_n\) so that
\[
     D_n\ge n^2,\qquad 16/D_n^2<\epsilon_n,\qquad
     (4/D_n)\max(8,B_n)\le 1/32 .
\]
Continue with the next transition. This defines one fixed metric independent of the semiclassical parameter. For each \(n\) now take the left trace \(a(\lambda)\) of the completed metric. Its value depends on all the later choices, but the same bound 8 applies. The right trace \(b(\lambda)\) has stayed fixed since the choice of \(D_n\).

### Matching

Let \(|t|\le1/2\), \(w=\pi+t\), \(\mu=w/D_n\) and \(\lambda=\mu^2\). In particular \(0<|w|<4\). Propagation from \(r=-b_n\) to \(r=-a_n\) on the constant plateau sends the data \((a,1)\) to
\[
    \left(a\cos w+\mu^{-1}\sin w,\ \cos w-\mu a\sin w\right).
\]
The right solution has data proportional to \((b,1)\). Equality of the two lines of Cauchy data is therefore equivalent, after multiplying the determinant by \(-\mu\), to
\[
  F(t)=(1+A(t)B(t))\sin t+(A(t)-B(t))\cos t=0,\qquad
    A=\mu a(\mu^2),\quad B=\mu b(\mu^2).
\]
Here \(A,B\) are holomorphic near the disk and have modulus at most \(1/32\). On its boundary,
\[
     2/5\le|\sin t|\le1,\qquad |\cos t|\le2 .
\]
Indeed the absolute tail of the sine series after its linear term is bounded by \(\sum_{j\ge3}2^{-j}/6=1/24\), and the cosine bound follows from the geometric series. Thus
\[
   |F(t)-\sin t|\le 1/1024+1/8<2/5 .
\]
Rouché's theorem gives a zero in the disk. Alternatively, if there were no zero on the closed disk, the maximum principle applied to \(1/F\) would contradict \(|F(0)|\le1/16\) and the lower bound \(2/5-1/1024-1/8\) on the boundary.

At a zero the propagated data are nonzero by invertibility of the transfer matrix. Matching produces a nonzero global solution which has finite form norm on the left and agrees up to a nonzero scalar with the outgoing solution on the right. Replacing that solution on the Euclidean end by its distorted version as in Section 3 produces a kernel element for \(A_{i\theta}(z)\). The change is smooth at the beginning of the deformation since the distortion equals the identity to all orders there. The angularly constant function belongs to \(\mathcal V\) by the left estimate and the exponential right decay, using radial truncation for approximation. Integration against compactly supported tests and then density prove the weak equation. Section 2 now gives a pole \(z_n\) of the full cutoff resolvent with
\[
       |z_n-n^2|=|\mu|^2\le16/n^4 .
\]
No pole so constructed can be in the upper half-plane, because the undistorted solution would be square-integrable at both ends with finite form norm, contradicting self-adjointness. A real pole from this matching is also impossible. The left data are real for real \(\lambda\) by uniqueness, giving zero flux on the plateau, whereas the outgoing solution has strictly positive flux times a nonzero squared modulus. Hence \(\operatorname{Im}z_n<0\).

## 5. Quantifiers in the semiclassical strip

For \(P(h)=-h^2\Delta_g\) the resolvent identity under the unitary conjugation is
\[
  y(P(h)-Z)^{-1}y^{-1}=h^{-2}(H-Z/h^2)^{-1}.
\]
It persists under continuation with cutoffs. For a fixed \(E>0\), set \(h_n=\sqrt E/n\) and \(Z_n=h_n^2 z_n\). These are poles with
\[
   |Z_n-E|\le16E/n^6,\qquad
   0<-\operatorname{Im}Z_n/h_n\le16\sqrt E/n^5 .
\]
Given any positive \(\delta,\gamma,h_0\), all sufficiently large \(n\) satisfy \(h_n<h_0\), \(|\operatorname{Re}Z_n-E|<\delta\) and \(-\gamma h_n<\operatorname{Im}Z_n<0\). This disproves the proposed implication for the geometric class in the question. The poles arise from radial waves on successively more distant regions of the second end. The hyperbolic orbits at the waist remain unchanged throughout the construction.

For a direct check of what fails at that end, take \(h=1/n\), the normalized constant angular factor and radial part \(u_n=D_n^{-1/2}\zeta((-r-a_n)/D_n)\) with the bump of Section 1. Its support escapes every compact set. In the conjugated space,
\[
   \|(h^2H-1)u_n\|=h^2D_n^{-2}\|\zeta''\| .
\]
In particular even an exterior estimate \(\|u\|\le C h^{-1}\|(h^2H-1)u\|\) for all smooth functions supported compactly far out in this end would fail. This observation explains the distinction between effective continuation and quantitative escape estimates. The pole assertion uses exact matching independently of these test functions.
