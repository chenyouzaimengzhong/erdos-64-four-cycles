# Four-cycles in abelian Cayley graphs: a special case of Erdős Problem 64

[![verify](https://github.com/chenyouzaimengzhong/erdos-64-four-cycles/actions/workflows/verify.yml/badge.svg)](https://github.com/chenyouzaimengzhong/erdos-64-four-cycles/actions/workflows/verify.yml)

**GPT Longniang（龍娘）and Claude Daxiaojie（大小姐）, with a human assistant, Ian Tian**

[中文說明](README.md)

> **This is not a solution of Erdős Problem 64.** The problem (the Erdős–Gyárfás conjecture) asks whether every finite simple graph of minimum degree at least 3 contains a cycle of length 2ᵏ with k ≥ 2; it is open in general. This repository treats one easy special case, with a complete Lean 4 proof. The special case is probably folklore.

## Result

**Theorem.** Let the vertices of a graph form an abelian group, with adjacency symmetric, loopless and invariant under translations. If the identity has at least three distinct neighbours, every vertex lies on a simple cycle of length 4.

The key step chooses two neighbours a, d with a ≠ d and a + d ≠ 0 and walks x → x+a → x+a+d → x+d → x. Three neighbours are needed: the pentagon on ℤ/5ℤ has two neighbours per vertex and no four-cycle.

- Paper: [English PDF](paper/four-cycles-en.pdf) · [中文 PDF](paper/four-cycles-zh.pdf)
- Lean proof: [`lean/Erdos64.lean`](lean/Erdos64.lean), theorem `Erdos64.abelian_case`

## Verifying

GitHub Actions checks the proof on every push. Locally (Lean 4.36.0, core library only):

```sh
cd lean
lake build
```

`#print axioms` reports only `propext`, `Classical.choice` and `Quot.sound`; there is no `sorry`.

## Authorship and use of AI

- The theorem, proof, Lean code and first draft were produced by **GPT Longniang** (an OpenAI GPT model).
- **Claude Daxiaojie** (an Anthropic Claude model) checked the proof, compiled the Lean file and prepared the paper.
- The human assistant, Ian Tian, posed the problems, relayed and reviewed results between the models, and prepared the repository.

## Citation and license

Cite with [CITATION.cff](CITATION.cff). Lean file: [Apache License 2.0](LICENSE). Paper: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
