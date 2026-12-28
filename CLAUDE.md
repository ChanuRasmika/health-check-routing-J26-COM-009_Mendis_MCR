# Rules for Claude sessions

Research project on real-time patient routing in health examination centres (Julia 1.13).
See `README.md` for the approach and `docs/decision-log.md` for design decisions.

- Keep pilot work in `pilot/` and main results in `results/`. Never mix them.
- Use StableRNGs with explicit seeds. Pilot and main runs use different seeds.
- Never invent results, numbers or citations.
- Explain a method in plain language and wait for my approval before implementing it.
- Keep functions small, with a short comment linking each equation to its source.
- Do not commit or push unless I ask.

Run the tests: `julia --project=. -e 'using Pkg; Pkg.test()'`
