---
title: Getting started
extraJS:
  - js/snippets.js
extraCSS:
  - css/site.css
---

# Getting started

VIK is a small and reasonably fast SMT solver for quantifier-free formulas, written in Scala 3. It runs on the JVM, in the browser and as a native binary.

## SMT-LIB scripts

VIK reads [SMT-LIB 2](https://smt-lib.org) scripts and answers the `check-sat` commands, one line each. With [Scala](https://www.scala-lang.org/download/) 3.10 or later, one command runs it on a script:

```sh
scala run --dep ch.epfl.lara:vik_3:0.1.0 -- problem.smt2
```

The snippets of this site are solved here, in your browser: press the **play button** in the corner of a block. They are editable, so change one and run it again. This one can be the `problem.smt2` of the command:

```smt2
(set-logic QF_UFLIA)
(declare-fun f (Int) Int)
(declare-const x Int)
(declare-const y Int)
(assert (<= x y))
(assert (<= y x))
(assert (not (= (f x) (f y))))
(check-sat)
```

## The Scala API

The solver is a library first, published as `ch.epfl.lara::vik` for the JVM, Scala.js and Scala Native. It needs Scala 3.10 or later.

With [Scala CLI](https://scala-cli.virtuslab.org), at the top of a source file:

```scala
//> using dep ch.epfl.lara::vik:0.1.0
```

With [sbt](https://www.scala-sbt.org), in `build.sbt`:

```scala
libraryDependencies += "ch.epfl.lara" %% "vik" % "0.1.0"
```

With [Mill](https://mill-build.org), in a module of `build.mill`:

```scala
def mvnDeps = Seq(mvn"ch.epfl.lara::vik:0.1.0")
```

On Scala.js and Scala Native, the coordinates take one more separator: `ch.epfl.lara::vik::0.1.0` with Scala CLI and Mill, `%%%` with sbt.

Terms and formulas are built directly, and the answers come back as values:

```scala
import ch.epfl.lara.vik.*
import ch.epfl.lara.vik.Formula.*
import ch.epfl.lara.vik.Term.*

val solver = Solver()
solver.declare("f", List(Sort.Int), Sort.Int)
solver.declare("x", Nil, Sort.Int)
solver.declare("y", Nil, Sort.Int)

val (x, y) = (Const("x"), Const("y"))
def f(t: Term) = App(Const("f"), List(t))

solver.assert(x <= y)
solver.assert(y <= x)
solver.assert(f(x) !== f(y))
solver.solve() // Unsat
```

The same with the language attached — a `Session` reads SMT-LIB text or `ch.epfl.lara.vik.smtlib` trees piece by piece, each in the scope the earlier pieces declared, and keeps the solver across them:

```scala
val s = Session()
s.run("(declare-fun f (Int) Int) (declare-const x Int) (declare-const y Int)")
s.assert("(and (<= x y) (<= y x))")
s.assert("(not (= (f x) (f y)))")
s.checkSat() // Some(false)
```

## The theories

VIK supports the following theories and their combinations:

| Theory | Decision procedure |
|---|---|
| [First-order logic](theories/first-order-logic.md) | Yes. |
| [Uninterpreted functions](theories/uninterpreted-functions.md) | Yes. |
| [Sorts](theories/sorts.md) | Yes: datatypes by their rules in the e-graph; a sort parameter as the theory of each instance, polymorphism being compiled away. |
| [Integer arithmetic](theories/integers.md) | Yes: branch and bound inside the small-model box. |
| [Real arithmetic](theories/reals.md) | Yes. |
| [Bit-vectors](theories/bit-vectors.md) | Yes, lowered to integers. |
| [Arrays](theories/arrays.md) | Yes. |

## The components

Each component is a module usable on its own, published under `ch.epfl.lara` as the artifact of the table:

| Component | Artifact | What it is |
|---|---|---|
| [E-graph](components/egraph.md) | `vik-egraph` | Congruence closure with backtracking, explanations, disequalities and rules. |
| [CDCL(T) solver](components/cdclt.md) | `vik-cdclt` | A CDCL SAT solver with a theory interface. |
| [LIA solver](components/lia.md) | `vik-lia` | A simplex over the integers with branch and bound. |
| [SMT-LIB 2 parser and printer](components/smtlib.md) | `vik-smtlib` | SMT-LIB 2 as written: the reader, sorts, terms, formulas, in and out. |
| [Solver](components/vik.md) | `vik` | The solver's trees and their lowering, the simplifier, the encoder, the theories, the solver and the session. |

## Where to go next

- [Tour](tour.md): each theory on an example, then incremental use, models and cores, and budgets.
- [Non-features](non-features.md): what VIK does not do, and what happens when a script asks for it.
- [Evaluation](evaluation.md): what it costs, warm and cold, against z3, cvc5, princess and SMTInterpol.
- The [API documentation](api/index.html) of the five modules, and the [repository](https://github.com/epfl-lara/vik).
