# Introduction to Theory of Computation

**Theory of Computation** examines what problems a computational model can solve using an algorithm, how efficiently it can solve them, and to what degree.

> **Central Question:** What are the fundamental capabilities and limitations of computers?

## Three Central Areas

The field divides into three core branches:

1. **Automata Theory:** Focuses on what can be computed using formal mathematical models of computation.
2. **Computability Theory:** Focuses on which problems are solvable or unsolvable in principle.
3. **Complexity Theory:** Focuses on how efficiently solvable problems can be computed (easy vs. hard).

### 1. Automata Theory

**Automata theory** builds formal mathematical models of computation that reflect real-world computers—essentially representing a physical computing machine on paper.

* **Computer / Automaton:** Any computing device or machine (e.g., laptop, desktop, calculator).
* **Mathematical Models of Computation:**
  * Finite Automata
  * Pushdown Automata (PDA)
  * Context-Free Grammar (CFG)
  * Turing Machine

> [!check] definition
> The device that can take input and change it's state is called computer

### 2. Computability Theory

**Computability theory** classifies problems into those that are solvable and those that are not.

* Some fundamental problems cannot be solved by any computer algorithm.
* *Example:* Determining in general whether an arbitrary mathematical statement is true or false cannot be automated by a general algorithm.

```mermaid
flowchart TD
    P[Problems] --> C[Computable by Designed Automata]
    P --> NC[Not Computable by Designed Automata]
```

### 3. Complexity Theory

**Complexity theory** classifies **computable** problems into computationally **easy** ones and computationally **hard** ones.

> **Central Question:** What makes some problems computationally hard and others easy?

- **Easy Problem:** Sorting a list of numbers in ascending order.
- **Hard Problem:** Scheduling classes for an entire university while satisfying practical constraints.

```mermaid
flowchart TD
    CP[Computable Problems] --> E[Computationally Easy Problem]
    CP --> H[Computationally Hard Problem]
```

## Scope in a Theory of Computation Course

In a typical _Theory of Computation_ course, instruction centers primarily on **Automata Theory** (designing and analyzing computing machines), while **Computability Theory** and **Complexity Theory** often receive deeper treatment in separate or dedicated courses. Because of this emphasis, _Theory of Computation_ is sometimes referred to as **Automata Theory**.


```mermaid
flowchart TD
    TOC[Theory of Computation] --> AT[Automata Theory]
    TOC --> CT[Computability Theory]
    TOC --> CX[Complexity Theory]
```

## Why Study Theory of Computation?

- **Hardware & Software Modeling:** Finite automata model many practical hardware systems and software behaviors.
- **Digital Circuits:** Helps in understanding software used to design and verify digital circuit behavior.
- **Compiler Design:** Provides the theoretical foundation for key compiler stages:
    - Lexical analyzer
    - Syntax analyzer
    - Semantic analyzer

## Summary

- **Theory of Computation / Automata Theory** formalizes computing machines on paper to study their capabilities and limits.
- Throughout the course, you design and study abstract computing models while building foundations for circuits, compilers, and deeper computability and complexity topics.

# Finite State Machine

Fundamental of Finite State Machine, State Equivalence and Minimization of Machine, Incompletely Specified Machine and Minimal Machine, Merger Graph and Compatibility Graph, Finite Memory and Definite Memory Machine, Information Lossless Machine and Inverse Machine.

