# Grounded branches and Laplacian peak transfer

For a vertex separator in a finite tree, two components with the same noninteger lowest grounded Laplacian eigenvalue cannot exchange Laplacian peak state transfer between any of their vertices. A consequence is that distinct vertices in the same automorphism orbit can admit peak transfer only if they are leaves with a common neighbor or are the endpoints of the single-edge tree. The edge-centered part uses the earlier isomorphic rooted-product obstruction. [Branch and automorphism proof](equal-grounded-branch-obstruction.md)

There is also a quantitative restriction for arbitrary pairs. At distance `d ≥ 3`, a peak-transfer pair must have at least one off-path branch with a sum of distances to the transfer path of at least `(d+1)^2/π²`. A sum over all off-path vertices has a separate lower bound asymptotic to `(d+1)^2/6`. The proof combines comparison with the path spectrum, the path-cofactor identity and the inverse grounded incidence matrix. [Path-complement proof](path-complement-obstruction.md)

The written arguments still leave the unbounded-distance question open. The supplied Lean modules verify the finite-dimensional flux projection and its strictly negative cross-coordinate entry, and the trace identity for the ancestor matrix. They can be checked with Lean 4.35.0 and Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679` using `sh replay-lean.sh /path/to/topic/lean/environment`.

The separate command `python3 check-distance-three.py` verifies the original distance-three example of Osborne and Houck. It uses exact rational arithmetic to recover the spectral support and peak amplitude. [Sources and comparison](public-literature-audit.md)

Coutinho, Guo and Schmeits provide the integrality criterion. Osborne and Houck pose the distance question and supply the branch shapes for the unequal-branch example. Shimizu provides the path-cofactor identity. Codex collaborators developed and checked the new obstructions and verification. Original prose is CC BY 4.0. Original code is Apache-2.0.
