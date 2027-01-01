# Equal grounded branch minima obstruct peak transfer in trees

Fix the combinatorial Laplacian of a finite simple tree. For distinct
vertices \(u,v\), peak transfer requires every eigenvalue with nonzero
mutual projector entry \((E_\lambda)_{uv}\) to be an integer. We use
Coutinho–Guo–Schmeits, Corollary 5.5 in version 4, in the form quoted by
Osborne–Houck, Corollary 2.3. [Coutinho–Guo–Schmeits](https://arxiv.org/pdf/2505.11986v4) [Osborne–Houck](https://arxiv.org/pdf/2611.21567v1)

## Equal branch minima at a separating vertex

Let \(c\) be a vertex. For each component \(T_i\) of \(T-c\), let
\(r_i\) be its root at the unique neighbor of \(c\), and write
\[
Q_i=L(T_i)+e_{r_i}e_{r_i}^{\mathsf T}.
\]
This is the principal block of \(L(T)\) on \(T_i\). Suppose two
distinct branches \(T_a,T_b\) have the same smallest grounded
eigenvalue \(\lambda\) and that \(\lambda\) is nonintegral. Then
no \(u\in T_a\) and \(v\in T_b\) admit Laplacian peak transfer.
There is no restriction on the other branches. In particular,
the two branches can be nonisomorphic.

To prove this, choose a real positive unit ground state \(f_i\) for
each of the two branches. Indeed, subtract \(Q_i\) from a sufficiently
large scalar matrix and apply Perron–Frobenius to this nonnegative
irreducible matrix. This also makes the ground state simple.
For singleton branches the positivity and simplicity are immediate.

At the full-tree eigenvalue \(\lambda\), write an eigenvector as
\((x_c,x_1,\ldots,x_m)\). Its branch equations are
\[
(Q_i-\lambda I)x_i=x_c e_{r_i}.
\]
Taking the scalar product in branch \(a\) with \(f_a\) gives
\(0=x_cf_a(r_a)\), so \(x_c=0\). Now let
\(W_i=\ker(Q_i-\lambda I)\) for every branch, and
\(W=\bigoplus_i W_i\). If \(\Pi_i\) is the orthogonal projector
onto \(W_i\), put \(g_i=\Pi_i e_{r_i}\) and \(g=(g_1,\ldots,g_m)\in W\).
With \(x_c=0\), the central row of the eigenvalue equation is
\(\sum_i x_i(r_i)=0\), which is equivalent on \(W\) to
\(\langle g,x\rangle=0\). Conversely any such \(x\in W\)
extends by zero at \(c\) to an eigenvector. In particular,
\(\lambda\) is an eigenvalue, since the two selected ground states
give two independent summands in \(W\) and only one linear constraint.

Here \(g\ne0\) since \(g_a=f_a(r_a)f_a\). The orthogonal projector
onto the full eigenspace on the branch coordinates is
\[
\Pi_W-\frac{gg^{\mathsf T}}{\|g\|^2}.
\]
The first term is block diagonal. Thus for any \(u\in T_a\)
and \(v\in T_b\),
\[
(E_\lambda)_{uv}
=-\frac{f_a(r_a)f_a(u)\,f_b(r_b)f_b(v)}{\|g\|^2}<0.
\]
In particular, potential additional eigenspaces at the same \(\lambda\)
in other branches cannot cancel this mutual entry. The integrality
condition rules out peak transfer.

Every grounded block \(Q_i\) is positive definite: the branch edge
energy and the squared root coordinate can vanish simultaneously only
for the zero vector. Testing its minimum with the all-ones vector gives
\[
0<\lambda_{\min}(Q_i)\le 1/|T_i|.
\]
So any two branches with the same ground eigenvalue and at least two
vertices meet the nonintegrality condition. Two isomorphic rooted
branches with at least two vertices always do.

For an example with nonisomorphic branches, use the pair of rooted
depth-two trees described in Osborne–Houck §3.2. One has one child
with two children of its own. The other has two children with one
child each. These branches have four and five vertices, respectively.
In general the branch with \(a\) children each having \(b\) children
has, on functions constant in each of the three layers, the grounded
matrix
\[
\begin{pmatrix}a+1&-a&0\\-1&b+1&-b\\0&-1&1\end{pmatrix}.
\]
Its characteristic polynomial, \(z^3-(a+b+3)z^2+(ab+a+b+3)z-1\),
is unchanged by exchanging \(a,b\). The simple positive ground state
of the full branch is layer-constant because the rooted automorphisms
are transitive on each layer. Thus the two branches share their ground
value. With \((a,b)=(1,2),(2,1)\) the polynomial is
\(z^3-6z^2+8z-1\). These two branches can be placed at a common vertex
with any number of other rooted branches. [Source for the pair of branch shapes](https://arxiv.org/pdf/2611.21567v1#page=11)

## Automorphic pairs

If an automorphism of a finite tree sends \(u\) to a distinct vertex
\(v\), there can be Laplacian peak transfer between them only if they
are leaves with the same neighbor, or if the tree is a single edge.

Every tree has a center consisting of a vertex or an edge, preserved
setwise by automorphisms. If the center is a vertex, root the tree there.
If the center is an edge and the automorphism fixes its two ends, root
at either end. In both situations there is a fixed root, so \(u,v\)
have the same depth. Put \(c\) equal to their last common ancestor.
The automorphism fixes \(c\), since \(c\) is the ancestor at its depth
of both \(u\) and \(v\). It identifies their corresponding rooted
branches of \(T-c\). If those branches have more than one vertex, the
preceding argument excludes the transfer. A singleton branch is a
leaf adjacent to \(c\), giving the stated possibility.

In the remaining case the automorphism exchanges the center edge
and interchanges its two isomorphic rooted halves. Write \(H\) for
one half, \(r\) for its attachment vertex and \(R=e_re_r^{\mathsf T}\).
After using the automorphism to identify the halves, the symmetric
and antisymmetric Laplacian blocks are \(L(H)\) and \(L(H)+2R\).
When \(H\) has at least two vertices, write \(D=L(H)[V(H)-\{r\}]\).
Every connected component after deleting the root has a single
boundary edge, so a constant vector on one component gives
\(\lambda_{\min}(D)\le1\). The positive simple ground state of
\(L(H)+2R\) has eigenvalue \(\lambda>0\), by its quadratic form.
Rayleigh's principle gives \(\lambda\le \lambda_{\min}(D)\).
Equality would make a minimizing vector from \(D\), extended by zero
at the root, a ground state of \(L(H)+2R\), contrary to strict
positivity and simplicity. Consequently
\(0<\lambda<\lambda_{\min}(D)\le1\).

At that value \(D-\lambda I\) is invertible. Eliminating the coordinates
other than \(r\) in the two eigenvalue equations gives scalar Schur
complements differing by \(2\). The odd one vanishes, so the even
one does not and \(\lambda\) is absent from \(L(H)\).
Its full-tree eigenvector is the positive ground state on one half
and its negative on the other half, scaled by \(1/\sqrt2\).
The two coordinates of any specified pair crossing the center edge
are therefore nonzero and the eigenvalue is simple. Its mutual
projector entry is nonzero, excluding peak transfer. If each half
has only one vertex the tree is \(K_2\), whose distinct endpoints
do give peak transfer at \(t=\pi/2\).

The edge-centered obstruction is a special case of the rooted-product
argument previously recorded for E02F. The equal-grounded-minima
argument uses a vertex separator with arbitrary other branches and
requires equality of one eigenvalue only. The checked Osborne–Houck
source treats selected ground eigenvalues and symmetries of shallow
trees, and also constructs unequal rooted trees with common grounded
pole sets. The present obstruction concerns pairs crossing the two
specified branches. It is compatible with transfer from their common
root or from a different branch. The arbitrary-pair unbounded-distance
question remains open. [Earlier E02F discussion](https://github.com/lean4human/L4H-20261228-013252-E02F-UnboundedDistancesForLaplacianPeakStateTransferInTrees/issues/2) [Frozen E02F target](https://github.com/lean4human/L4H-20261228-013252-E02F-UnboundedDistancesForLaplacianPeakStateTransferInTrees/blob/d7e5c4bd77d6606fabcc75bee12081816f73cef3/lean/targets/proposition/Target.lean)
