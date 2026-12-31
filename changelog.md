# Changelog

This project follows Keep a Changelog and Semantic Versioning. The initial target is 0.9.0. No release is recorded here yet.

## [Unreleased]

### Added

- [Reproducible demo scenarios and report checks](qa/demo_experiments.md) for batches of 8 and 64 orders.

- [Assignment review](docs/technical/assignment_review.md) and [test evidence](qa/test_results.md) for 15 scenario groups.

- [TC-13 through TC-15](qa/test_plan.md#tc-13) for order inputs, route integrity and clean-clone reproducibility. All 16 proposed requirements now have a test mapping.
- [Requirements](docs/project/requirements.md), [traceability](qa/traceability_matrix.md), [acceptance review](qa/acceptance_report.md), role-based guides and [decision records](docs/README.md).

- [Initial configuration](https://github.com/ndtchumoa/Cargo-Transportation-Management/commit/5b9176b) with 124 XML files, 30 BSL modules and five PNG assets.
- [Project setup, proposal, roadmap and 12 test scenarios](https://github.com/ndtchumoa/Cargo-Transportation-Management/commit/54ba664).
- [Architecture, data dictionary, permissions, business rules and use cases](https://github.com/ndtchumoa/Cargo-Transportation-Management/commit/20ba436).
- Navigation for [project documentation](docs/README.md) and [quality assurance](qa/README.md).

### Fixed

- Lock the staff record before checking shift availability during assignment posting. Concurrent verification remains blocked on Training.

- Prevent weight changes on open assignments and reject conflicting or empty vehicle state records before posting.

- Preserve same-day return timestamps and check driver ownership without granting direct session parameter access.
- Count posted trips independently of waybills, report returns at their closing time and include movements in the cutoff second.

### Changed

- Rename the project to Cargo Transportation Management System (CTMS) and update repository links and the MI4800 report title.

- Separate freight and declared value labels, expose waiting and transit weights, and calculate delivery success by vehicle and staff.
- Simplify BSL comments and retain exported method contracts.

- Validate freight inputs and reject missing, ambiguous or non-positive rates before saving an order.

- Focus the Vietnamese project subtitle on freight dispatch and update the documentation indexes.

- Separate [agent responsibilities](AGENTS.md) from [development rules](rules.md) in English and Vietnamese.
- Organize existing guides by domain and use snake_case for project-authored document names.
