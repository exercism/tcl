# Instructions

In this exercise, you are writing helper procedures to help a freelancer calculate their daily rates, apply client discounts, estimate monthly billing, plan project budgets, and adjust billable day counts.

You have five tasks to implement.

## 1. Calculate the daily rate

Define the `dayRate` procedure that takes an `hourlyRate` and returns the daily rate for `8` billable hours as a floating-point number.

```tcl
dayRate 89
# => 712.0
```

## 2. Calculate a discounted price

Define the `applyDiscount` procedure that takes `beforeDiscount` and `discount` (a percentage such as `10` or `10.5`) and returns the discounted price as a floating-point number without rounding.

```tcl
applyDiscount 150 10
# => 135.0
```

## 3. Calculate the monthly rate

Define the `monthlyRate` procedure that takes an `hourlyRate` and a `discount`.
A billable month has `22` working days.
Return the discounted monthly rate rounded **up** to the nearest whole integer.

```tcl
monthlyRate 89 42
# => 9086
```

## 4. Calculate the number of workdays in a budget

Define the `daysInBudget` procedure that takes a `budget`, an `hourlyRate`, and a `discount`.
Calculate how many complete discounted workdays fit within the budget, rounded **down** to the nearest whole integer.

```tcl
daysInBudget 20000 89 20
# => 35
```

## 5. Adjust billable days

Define the `adjustBillableDays` procedure that takes an integer `days` count and an integer `delta` (which may be positive or negative), updates `days` in place using `incr`, and returns the updated count.

```tcl
adjustBillableDays 10 5
# => 15

adjustBillableDays 10 -3
# => 7
```
