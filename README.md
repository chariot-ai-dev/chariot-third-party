# Third-party sources
Sources that Chariot builds itself, pinned as git submodules, so that every build uses the same ones.

| What | Version | Licence | Used for |
|---|---|---|---|
| [blasfeo](https://github.com/giaf/blasfeo) | 0.1.4.2 | BSD-2-Clause | matrix kernels for the processor at hand |
| [fatrop](https://github.com/meco-group/fatrop) | v1.1.8 | BSD-2-Clause, parts derived from IPOPT EPL-2.0 | the solver of the trajectory planner |

- `build-solver.sh TARGET PREFIX` builds both for one processor. They belong together: the matrix layout depends on the target.
- `python/planner.txt` pins the Python tools (CasADi and others) with their hashes. They run at build and test time only, never on the vehicle.
- A new version: check out its tag in the submodule, run the solver's tests, commit. Only versions that passed the tests.
- Sources without a clear licence do not belong here.
Get them with `git clone --recurse-submodules --shallow-submodules`.
