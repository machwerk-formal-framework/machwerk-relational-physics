# Minimal context-admissibility test

Take two explicitly recorded rate contexts: C_A=(1,1,1) and C_B=(2,1,1),
all rates in the same declared unit. Their oriented TRD edges are (1,1,1)
and (2,1,1/2), respectively. Both products equal 1; the query S=X_12 has
values 1 and 2. There is no contradiction because the contexts differ.

For each context use a specified partial projection
$\Pi_C:D_C\to Y_C$. Its unique-fiber set is
$A_C=\{u\in D_C:|\Pi_C^{-1}(\{\Pi_C(u)\})|=1\}$.
With specified partial operations $T_i$, define
$\mathcal F_C(S)=\{u\in A_C:\text{all }T_i(u)\text{ are defined and lie in }S\}$.
The domain $m_2(C)=\nu\mathcal F_C$ is the greatest operation-closed
subset of $A_C$, not merely $A_C$.

If the context is omitted, the two answers may be underdetermined rather
than inconsistent. If the context, input and single-valued query are fixed,
the incompatible assignments S=1 and S=2 cannot both hold.

CRA requires explicit shared context, domain, projection and comparison
structure. A separately observed third edge can test cycle closure;
three derived ratios alone cannot validate a model.
