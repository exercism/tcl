# Design

## Goal

The goal of this exercise is to introduce basic object-oriented programming in Tcl using TclOO (`oo::class create`, `constructor`, `method`, `my`, `self`, `new`, and `create`).

## Learning objectives

- Define a class with `oo::class create` and initialize per-instance state in `constructor`.
- Store and update per-object state with `variable` inside constructors and methods.
- Define and invoke instance methods using `new`, `create`, and `destroy`.
- Call sibling methods on the current object with `my`.
- Query the current object's command name with `self`.

## Out of scope

- Class-level `variable` declarations, unexported methods, `oo::define`, `oo::objdefine`, and `unknown` (covered in `tcloo-state-and-encapsulation`).
- Inheritance, `superclass`, `next`, `mixin`, and `filter` (covered in `tcloo-inheritance-and-mixins`).

## Concepts

The Concepts this exercise unlocks are:

- `tcloo-basics`

## Prerequisites

- `namespaces`
- `procedures`
