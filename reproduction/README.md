# Reproduction material for MACHWERK, second edition

This directory reproduces selected finite and numerical examples from the
[second edition](https://doi.org/10.5281/zenodo.25557750), particularly the final research case on quantum gate error characterization. It is not a general quantum-process tomography package.

## Quick start

Python 3, standard library only. From the repository root:

    python3 -m unittest discover -s reproduction/tests -v
    python3 reproduction/quantum/gegenproben.py
    python3 reproduction/quantum/pruefkalkuel.py phase -- 1/2 -1/2
    python3 reproduction/quantum/pruefkalkuel.py phase 1/2 1/4 --y 0
    python3 reproduction/quantum/pruefkalkuel.py trd 0,1,5/4 1,2,5/4 0,2,25/16

The phase command evaluates exactly the fiber for the specified channel factor
g with |g| ≤ 1 and observations a = Re(g), b = Re(g²). It returns two possible
signs when |Im(g)| is nonzero and the observed data cannot distinguish them.
If y is supplied, it checks that y² = a² − b. Phase at g = 0 is undefined.
It does not identify an arbitrary quantum channel.

The graph command checks exact positive ratio closure on a simple graph,
including across coupled cycles. Acyclic graphs can be consistent but have no
nontrivial internal cycle check; the cycle rank is reported separately. Data
provenance and independent measurement of the edges must be established
outside the calculator. Its logarithmic residuals are floating-point diagnostics,
not uncertainty estimates.

The Python reference module [core.py](core.py) implements the finite partition
of a partial map, factorization of a finite quantity through its observation,
and the greatest recursively closed reconstructible domain m2. The tests
include ambiguity versus undefined evaluation, a fiber-constant quantity on a
non-singleton fiber, loss of closure, empty greatest fixed point, and cycle
inconsistency. The discrete sign-boundary check requires an actual directed
two-edge crossing through zero, not merely two outgoing edges. This makes its
semantics agree with Chapter 2 of the monograph.

The release audit adds independent enumeration of 4,096 possible four-vertex
comparison graphs (also in reverse orientation), 256 partial maps with 24
bijective source recodings each, explicit locally closed triangles with a
globally inconsistent square, and boundary/closure counterexamples.
The full suite has 25 tests; the quantum reproduction additionally checks
4,221 rational admissibility cases. These finite checks support, but do not
replace, the general mathematical proofs.

## Data provenance

[Reference CSV](quantum/iqm-referenzwerte.csv) contains **published fitted
estimates and rounded effective parameters**, not experimental raw data or
newly acquired laboratory measurements. A blank uncertainty field means the
uncertainty was not transcribed from the indicated source, not zero uncertainty.

Primary paper: F. Marxer et al., *PRX Quantum* 7, 020333 (2026),
[DOI 10.1103/n86s-2b88](https://doi.org/10.1103/n86s-2b88).
Numeric references: [arXiv:2508.16437v1](https://arxiv.org/abs/2508.16437v1),
Fig. 3(a/c), sections III.C and V.B, appendix H.

The affine repetition-error check uses the reported values for n=1,3,5:
0.00057, 0.0020, 0.0040. Their second finite difference is 0.00057.
The interval [0.00020, 0.00094] is a sensitivity interval using the reported
marginal error bars; it is not a guaranteed confidence interval or proof of a
particular physical mechanism. The code also reproduces the reference
incoherent-error estimate from the specified rounded inputs.

On macOS, the original illustrative figure can be rendered with Swift/AppKit:

    swift reproduction/quantum/grafik.swift Quantengatter-Vergleich.png

Analytical examples use deliberately constructed parameters, not hardware fits.
Reproducing a reference arithmetic calculation does not constitute independent
experimental validation of the framework.
