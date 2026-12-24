# MACHWERK | Formal Core, Second Edition

**Axiomatic relational mathematics for model comparison, structural identifiability and the analysis of information loss.**

[Monograph (2nd edition, open access)](https://doi.org/10.5281/zenodo.25557750) · [Formal core](#formal-core) · [Worked examples](formal_core/examples/) · [Quantum computing research case](reproduction/README.md) · [ORCID](https://orcid.org/0009-0002-2093-8525)

**Hardcover (second expanded edition):** 458 pages · ISBN 979-8-1563-2007-3 · [Amazon](https://www.amazon.de/dp/B0HXLKZNP7)

MACHWERK develops a mathematical calculus for testing what follows from a specified system of relations, operations and observations. Its reference domain requires no presupposed Euclidean geometry, metric, physical container or fundamental time parameter. These structures can be supplied explicitly where an application requires them.

The second, expanded edition (450 pages, German, published 23 December 2026) distinguishes four typed Schwarz boundaries, derives a recursive validity domain, and extends Three-Reaction Dynamics (TRD) to coupled comparison networks. It includes a research case on quantum gate error characterization based on published experimental estimates.

## What can be determined from observations?

Let a model specify an admissible relational set $U$, a partial observation map $\Pi:D\to Y$ with $D\subseteq U$, and operations $\mathcal T$.

The fiber at $y$ is $F(y)=\{u\in D:\Pi(u)=y\}$. A unique state is reconstructible exactly when its fiber is a singleton. A quantity $q:D\to Z$, however, may be determined even from a many-element fiber: it factors through $\Pi$ exactly when it is constant on every fiber. Distinguish state reconstruction from identification of a particular quantity or predicate.

For example, consider $D=\{a,b,c\}$, $\Pi(a)=\Pi(b)=0$, $\Pi(c)=1$. The inverse image of 0 is $\{a,b\}$, while that of 1 is $\{c\}$. If $q(a)=q(b)$, the value of $q$ is identified at observation 0 although the state is not.

## Formal core

### U-space and projections

- [U-space](u_space.tex): typed relational configurations, without an assumed ambient geometry.
- [Projection and fibers](projection_definition.tex): partial maps, domains, images and information loss.
- [Injectivity and invertibility](injectivity_and_invertibility.tex): inverse of an injective restriction versus a unique preimage in the full specified domain.
- [CRA](axioms/cra_axiom.tex): compatible types, validity conditions, reference changes and explicit context transitions.

### Four Schwarz boundaries

[Schwarzgrenze: definitions, examples and combination rules](schwarzgrenze.tex) (Chapter 2 of the monograph).

| Type | Diagnostic | Required structure |
| --- | --- | --- |
| 1 | One-sided zero, $q=0$ | Defined nonnegative quantity with zero admissible |
| 2 | Two-sided zero/sign or phase transition | Defined signed evaluation and specified transitions or topology |
| O | Open projection: multiple compatible states | Non-singleton observation fiber |
| P | Closed projection: $u\notin D$ | Evaluation is undefined, not numerically zero |

The diagnoses are typed and context-dependent; multiple diagnoses can apply to one state. Type 1 is not mandatory. A boundary need not be a geometric surface. Bijections transporting the relevant structure preserve its diagnoses; non-injectivity alone does not establish physical scale invariance.

### Recursive validity domain

Let $A=\{u\in D:|F(\Pi(u))|=1\}$ be the individually reconstructible starting set. Given a specified family of partial operations $\mathcal T$,

$$
\mathcal F(S)=\{u\in A:\forall T\in\mathcal T,\ u\in\operatorname{dom}T\ \text{and}\ T(u)\in S\}.
$$

The strict validity domain $m_2=\nu\mathcal F$ is the greatest fixed point of this operator: the largest subset of $A$ closed under all specified operations. It can be empty, and closure is not a claim of dynamical stability. $m_3$ denotes a separately specified formal extension, not automatically a complementary geometric region. $\Delta_0$ is a typed diagnostic marker, not a value or additional state.

See [m2](m2_definition.tex), [fixed-point construction](axioms/meta/fixpoint_m2.tex), [m3](m3_definition.tex) and [Delta Zero](delta_zero.tex).

### Three-Reaction Dynamics (TRD)

The minimum is three distinct comparison edges forming a simple cycle. Additional relations and coupled TRD units are allowed. For positive representatives $R_i$, set $X_{ij}=R_i/R_j$. The minimum closed triangle satisfies

$$X_{12}X_{23}=X_{13}.$$

There are two independent quotient coordinates and one closure condition. If all three numerical comparisons are independently obtained, the residual $\varepsilon=\log X_{12}+\log X_{23}-\log X_{13}$ tests compatibility; if one edge is computed from the others, closure is an identity, not independent evidence. For coupled networks, closure on every cycle (or a cycle basis) is necessary and sufficient for global positive ratio realization. Physical interpretation needs an independently specified output law and calibration; closure does not itself produce a physical law or a dynamical generator.

See [TRD axiom](axioms/trd_axiom.tex) and [process/rate definitions](process_and_rate_definition.tex).

## Scientific applications

### Quantum computing: model discrimination and experimental design

The second edition contains a worked comparison of coherent, stochastic and temporally correlated quantum gate errors. Distinct models can produce the same single-gate observable while giving different repeated-gate or phase-sensitive measurements. The case separates structural identifiability, uncertainty and model assumptions.

- Exact model counterexamples and a finite fixed-point test.
- Fiber reconstruction for a complex channel factor, including sign ambiguity and undefined phase at the origin.
- Reanalysis of published experimental estimates by Marxer et al., *PRX Quantum* **7**, 020333 (2026), [DOI](https://doi.org/10.1103/n86s-2b88).
- A finite-difference check of the dependence of gate error estimates on repetition count, with explicit uncertainty assumptions. The supplied data are published estimates, not raw laboratory measurements.

[Runnable reproduction and reference data](reproduction/README.md).

For an application-focused standalone Python interface, see the dedicated [MACHWERK Quantum Gate Analysis repository](https://github.com/machwerk-formal-framework/machwerk-quantum-gate-analysis). It includes configurable model comparisons, contrasts for independently supplied estimates, and regression tests. The versioned Formal Core release remains unchanged.

### Other examples

[Applications](applications/) · [Formal examples](formal_core/examples/) · [Boundary tests](formal_core/boundary_tests/) · [Demonstrations](formal_core/demonstrations/) · [Quantity definitions](formal_core/derived_quantities/)

The examples demonstrate mathematical conditions or expose missing assumptions; they do not establish alternative physical theories, validate a universal physical model, or replace independent experiments.

## Run the numerical checks

Python 3; no third-party packages required.

    python3 -m unittest discover -s reproduction/tests -v
    python3 reproduction/quantum/gegenproben.py
    python3 reproduction/quantum/pruefkalkuel.py phase -- 1/2 -1/2

The .tex fragments are mathematical documentation, not executable programs. Use the book for complete derivations and references. The reproducibility scripts are small, explicitly scoped numerical and finite-structure checks.

## Citation

Stefan Schwarz (2026). *MACHWERK: Formale Bedingungen physikalischer Beschreibbarkeit und Three-Reaction Dynamics*. Second, expanded edition. Zenodo, 450 pp. DOI: [10.5281/zenodo.25557750](https://doi.org/10.5281/zenodo.25557750).

- First edition (historical reference): [10.5281/zenodo.18478523](https://doi.org/10.5281/zenodo.18478523).
- Concept DOI for all editions: [10.5281/zenodo.18478522](https://doi.org/10.5281/zenodo.18478522).
- Author: Stefan Schwarz, independent researcher, [ORCID 0009-0002-2093-8525](https://orcid.org/0009-0002-2093-8525).
- The Zenodo monograph is licensed CC BY 4.0. Cite the exact edition used.

The mathematical background includes fixed-point theory, quotient/fiber constructions, partial maps, pairwise comparison matrices and graph cycle consistency. The monograph identifies these precedents and the specific way MACHWERK combines them; it does not claim that basic mathematical identities are newly discovered.
