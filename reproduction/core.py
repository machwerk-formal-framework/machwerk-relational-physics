"""Finite mathematical reference implementations for MACHWERK, second edition.

The source is an explicitly given finite set of hashable states.
An observation is a dictionary from its domain into hashable observations.
Undefined means absence of a key, not an observation whose value is zero or None.
"""
from collections import defaultdict


def partition(source, observation):
    """Return disjoint (singleton-fiber, ambiguous, undefined) source subsets."""
    source = set(source)
    if not set(observation) <= source:
        raise ValueError("observation domain must be contained in source")
    fibers = defaultdict(set)
    for u, y in observation.items():
        fibers[y].add(u)
    single = {u for u, y in observation.items() if len(fibers[y]) == 1}
    ambiguous = set(observation) - single
    undefined = source - set(observation)
    return single, ambiguous, undefined


def factor_quantity(observation, quantity):
    """Return induced quantity on the image, or raise on nonconstant fibers."""
    if set(quantity) != set(observation):
        raise ValueError("quantity and observation must have the same domain")
    output = {}
    for u, y in observation.items():
        q = quantity[u]
        if y in output and output[y] != q:
            raise ValueError("quantity is not constant on an observation fiber")
        output[y] = q
    return output


def greatest_validity_domain(source, observation, operations):
    """Greatest fixed point of F(S) for finite source and partial operations.

    Each T is a mapping with keys from source. Values outside source are allowed
    as explicitly modeled departures; missing keys are undefined operations.
    """
    source = set(source)
    a, _, _ = partition(source, observation)
    operations = tuple(operations)
    if any(not set(op) <= source for op in operations):
        raise ValueError("operation domain must be contained in source")
    s = a
    while True:
        t = {u for u in a if all(u in op and op[u] in s for op in operations)}
        if t == s:
            return t
        s = t


def one_sided_zero(evaluation):
    """Type 1 for a finite nonnegative evaluation with zero and positive values."""
    if not evaluation or any(value < 0 for value in evaluation.values()):
        raise ValueError("evaluation must be nonempty and nonnegative")
    if 0 not in evaluation.values() or not any(v > 0 for v in evaluation.values()):
        raise ValueError("this type-1 construction requires attainable zero and positive values")
    return {u for u, v in evaluation.items() if v == 0}


def signed_transition_zero(evaluation, neighbors):
    """Discrete type 2 using a specified adjacency to both sign regions.

    This finite diagnostic is not the topological-closure definition for a
    continuous model. States at zero must have a defined positive and negative
    adjacent state in the supplied relation.
    """
    result = set()
    for u, value in evaluation.items():
        if value == 0:
            adj = [evaluation[v] for v in neighbors.get(u, ()) if v in evaluation]
            if any(v > 0 for v in adj) and any(v < 0 for v in adj):
                result.add(u)
    return result
