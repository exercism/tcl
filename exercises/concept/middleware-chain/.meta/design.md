# Design

## Goal

The goal of this exercise is to introduce TclOO inheritance, `next` delegation, composable mixins, cross-cutting method filters, and Tcl 9's `oo::abstract` and `oo::singleton` metaclasses.

## Learning objectives

- Define non-instantiable base classes with `oo::abstract`.
- Inherit and override methods and constructors using `superclass` and `next`.
- Compose independent behaviors over existing objects using `mixin` and `oo::objdefine`.
- Intercept all method calls on a class using `filter`, `self target`, and `next {*}$args`.
- Manage shared single-instance state with `oo::singleton`.

## Out of scope

- Custom metaclasses beyond `oo::abstract` and `oo::singleton`.
- Dynamic method forwarding (`forward`) and `nextto`.

## Concepts

The Concepts this exercise unlocks are:

- `tcloo-inheritance-and-mixins`

## Prerequisites

- `tcloo-state-and-encapsulation`
