# A path-complement spectral obstruction for tree peak transfer

Let \(u,v\) lie at distance \(d\ge3\) in a finite simple tree \(T\).
Put \(P\) equal to their unique vertex path and \(m=d+1\). Attachments
are the components \(C\) of \(T-P\), each joined by a single edge
to one vertex of \(P\). For \(x\in C\), write \(h(x)\) for its
distance to \(P\).

If \(u,v\) have Laplacian peak transfer, some attachment \(C\) satisfies
\[
\sum_{x\in C}h(x)\ \ge\
\frac{1}{2-2\cos(\pi/m)}
\ \ge\ \frac{m^2}{\pi^2}.
\]
In particular its order times its maximum depth is at least \(m^2/\pi^2\).
The aggregate condition is stronger when there are several low modes:
\[
\sum_{x\notin P}h(x)
\ \ge\
\sum_{1\le j<m/3}\frac{1}{2-2\cos(\pi j/m)}
\ \ge\
\frac{m^2}{\pi^2}\sum_{1\le j<m/3}\frac{1}{j^2}.
\]
The last expression is asymptotic to \(m^2/6\) as \(d\to\infty\).
In particular no pair at distance at least three whose own connecting path
is dominating can have peak transfer when every off-path component
is a singleton.

Write \(L=L(T)\) and \(Q=L[V(T)-P]\). Shimizu's path-cofactor formula
expresses the \(uv\) resolvent entry as
\[
(zI-L)^{-1}_{uv}
=(-1)^d\frac{\det(zI-Q)}{\det(zI-L)}.
\]
The same entry is \(\sum_\theta (E_\theta)_{uv}/(z-\theta)\). By the
Laplacian integrality criterion for peak transfer, each \(\lambda\in(0,1)\)
in the spectrum of \(L\) has zero mutual coefficient. The fraction in
the cofactor formula is analytic at \(\lambda\). Thus if \(\lambda\)
has multiplicity \(r\) in \(L\), then it has multiplicity at least \(r\)
in \(Q\). This argument uses the multiplicities of the characteristic
polynomials, regardless of the multiplicity of the full-tree eigenspace.
[Path-cofactor formula, Lemma 4.1](https://zenodo.org/records/23221816/files/arithmetic_peak_v0.2.1.pdf) [Integrality criterion, Osborne–Houck, Corollary 2.3](https://arxiv.org/pdf/2611.21567v1)

For the path \(P\) itself, the ordered Laplacian eigenvalues, beginning
with zero, are \(p_j=2-2\cos(\pi j/m)\), \(0\le j<m\). Extend any
function on \(P\) to the whole tree by keeping it constant on each
attachment, using the value at the attachment's path vertex. This
preserves the edge energy, increases the squared norm, and is an
injective linear map. Extending the span of the first \(j+1\) eigenvectors
of \(P\) and applying the min-max principle therefore gives
\[
\lambda_j(L)\le p_j\qquad(0\le j<m)
\]
with multiplicities and with \(\lambda_0(L)=0\). The tree is connected,
so each \(\lambda_j(L)\) for \(1\le j<m/3\) belongs to \((0,1)\) and must
appear in \(Q\), with its multiplicity when those indices repeat.

The grounded block \(Q_C=L[C]\) of an attachment is positive definite.
Root \(C\) at its unique neighbor of \(P\). Index one row per vertex
\(x\in C\) in the grounded incidence matrix \(A_C\), whose row records
the difference between the value at \(x\) and its parent (the parent
value is set to zero if the parent lies in \(P\)). Then
\(Q_C=A_C^{\mathsf T}A_C\). Order vertices by increasing depth.
The matrix \(A_C\) is triangular with unit diagonal. Its inverse has
entry 1 at \((x,y)\) exactly when \(y\) lies on the path from \(x\)
to \(P\), excluding the path vertex, and has entry 0 otherwise.
Indeed each value is the sum of the successive differences back
to the grounded path vertex. Hence
\[
\operatorname{tr}(Q_C^{-1})
=\sum_{x,y}|(A_C^{-1})_{xy}|^2
=\sum_{x\in C}h(x).
\]
The block containing \(\lambda_1(L)\) contributes at least its reciprocal
to this trace. Summation over the direct-sum blocks bounds the aggregate
reciprocal sum by the total trace. Finally
\(2-2\cos t=4\sin^2(t/2)\le t^2\), giving the displayed constants.

The necessary branch condition controls where complexity must occur
relative to the transfer path. It gives neither a universal upper
distance cutoff nor a family with unbounded transfer.
