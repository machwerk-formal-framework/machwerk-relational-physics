# Revision history

## Second edition alignment – 2026-12-23

This revision aligns the repository with the mathematical second edition
([version DOI](https://doi.org/10.5281/zenodo.25557750)).

- Defined partial projections, singleton/multiple/undefined fibers, and the
  factorization criterion for identifiable quantities.
- Distinguished all four typed Schwarz boundaries and their conditions.
- Replaced a static injectivity set with the greatest operation-closed
  validity domain m2; distinguished formal extensions from missing definitions.
- Specified the minimum three-edge comparison cycle, positive ratio
  realizability, global graph closure, scope of invariance and independent calibration.
- Revised all worked examples, boundary tests, quantity definitions and
  demonstrations to state the reference model, scope and required assumptions.
  The historical paths remain available; overlapping core files are marked as
  synchronized copies and historical physical hypotheses as conditional examples.
- Added reproducible gate-error calculations, reference-estimate CSV, finite
  structural algorithms and executable regression tests.

The final release audit tightened the discrete type-2 implementation to
require an allowed directed crossing through zero and checked graph closure
against an independent simple-cycle oracle on 4,096 graph assignments,
including reversed orientations. It also checked the type O/P partition and
covariance under source/target recoding, as well as compatible quantities
on non-singleton fibers and recursive closure. The expanded 25-test suite
and quantum reproduction pass locally.

The revised repository is a mathematical reference and reproduction resource.
It does not claim independent confirmation of physical theories or a general
experimental validation of the formalism. Historical editions can be consulted
through the [first edition](https://doi.org/10.5281/zenodo.18478523) and
the Git history.
