# Health Check Routing

**Real-time routing of patients through health examination centres, using simulation only when it is worth the cost.**

> **Status:** early development. The method is being tested and there are no final results yet.

## The problem

A patient at a health examination centre takes several tests, such as blood collection, ECG, ultrasound and X-ray, and then sees a doctor. Many of these tests can be taken in any order, so each time a patient finishes one, someone has to decide where they go next.

That choice is harder than it looks. Service times are random, and sending one patient to a station changes the waiting time of everyone who needs it later. The shortest queue ignores these effects. Simulating the possible futures of each option captures them, but costs computing time at every decision.

This project asks:

> **When can the future effect of a routing choice be estimated without simulation, and when is simulation worth its cost?**

## Approach

**1. Estimate.** Analytic Workflow Propagation (AWP) predicts where current patients will go next, turns that into expected demand at each station, and scores each option by the total waiting it is expected to cause.

**2. Check the margin.** Suppose every score is within $\varepsilon$ of the value that simulation would give. If the best option leads the next best by more than $2\varepsilon$, both must choose the same test.

**3. Simulate only if needed.** When the options are too close to separate, Monte Carlo rollout makes the decision.

```mermaid
flowchart LR
    A[Patient finishes a test] --> B[Score each option with AWP]
    B --> C{Clear winner?}
    C -->|Yes| D[Send patient to best option]
    C -->|No| E[Run rollout]
    E --> D
```

Steps 2 and 3 are a design under investigation. In practice $\varepsilon$ is not known in advance, so estimating it reliably is part of the work.

## What this project investigates

- **Accuracy:** how closely the analytic scores match simulation.
- **Sources of error:** how much comes from predicting patient movement, from the waiting-time formula, and from the scoring.
- **Limits:** how load, service-time variability and centre size affect reliability.
- **Computing time:** how much simulation can be avoided without increasing patient waiting.

Fixed order, shortest queue, shortest expected wait and full rollout serve as reference policies.

## Repository structure

```
pilot/         early tests, kept separate from the main results
src/           simulator and routing methods
test/          automated tests
experiments/   settings and random seeds for the main runs
results/       results from the main runs only
docs/          decision log and technical notes
```

## Getting started

Requires [Julia](https://julialang.org) 1.13 or later.

```bash
git clone <repository-url>
cd health-check-routing
julia --project=. -e 'using Pkg; Pkg.instantiate()'
```

## Roadmap

- [ ] Single-queue simulation checked against the known formula
- [ ] Waiting-time formula tested on one station
- [ ] Full centre simulator built and verified
- [ ] Reference policies and rollout
- [ ] AWP and error analysis
- [ ] Margin rule and selective simulation
- [ ] Main experiments

## Reproducibility

- Package versions are recorded in `Project.toml` and `Manifest.toml`.
- Pilot runs and main experiments use different random seeds.
- The method is frozen and tagged before the main experiments begin.
- Design changes are recorded in `docs/decision-log.md`.

## Scope

This is a simulation study. It uses no patient data, has not been clinically validated, and is not intended for medical decisions.

## Author

M. C. R. Mendis
