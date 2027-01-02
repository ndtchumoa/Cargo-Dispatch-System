# Changelog

This project follows Keep a Changelog and Semantic Versioning. Dates below refer to the tagged commits.

## [Unreleased]

### Release candidate v0.9.3

- [Acceptance review](qa/acceptance_report.md) pending owner approval. All 60 executed cases passed. Six concurrency cases (TC-11.A–F) remain blocked. The exception applies only to v0.9.3.
- v0.10.0 requires two-session verification and resolution of any discrepancies in all six cases.

### Added

- [Roadmap to v1.0.0](docs/project/roadmap.md) and 18 additional [test cases](qa/test_cases.md), including 10 for the planned v0.9.3 regression cycle.

### Changed

- Rename the project to Cargo Transportation Management System (CTMS) and update repository links and the MI4800 report title.
- Distinguish the [v0.9.3 acceptance status](qa/acceptance_report.md) from earlier test results.

### Fixed

- Block route changes on assigned orders and segment edits on routes with open assignments.
- Reject deletion-marked vehicles and staff at posting. Preserve maintenance and inactive states on reversal.
- Require a completed or returned waybill for each assigned order before manual or automatic vehicle release.

## [0.9.2] - 2026-12-31

### Fixed

- Lock the staff record before checking shift availability during assignment posting. Concurrent verification remains blocked on Training.

## [0.9.1] - 2026-12-31

### Fixed

- Prevent weight changes on open assignments and reject conflicting or empty vehicle state records before posting.

## [0.9.0] - 2026-12-31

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

- Preserve same-day return timestamps and check driver ownership without granting direct session parameter access.
- Count posted trips independently of waybills, report returns at their closing time and include movements in the cutoff second.

### Changed

- Separate freight and declared value labels, expose waiting and transit weights, and calculate delivery success by vehicle and staff.
- Simplify BSL comments and retain exported method contracts.

- Validate freight inputs and reject missing, ambiguous or non-positive rates before saving an order.

- Focus the Vietnamese project subtitle on freight dispatch and update the documentation indexes.

- Separate [agent responsibilities](AGENTS.md) from [development rules](rules.md) in English and Vietnamese.
- Organize existing guides by domain and use snake_case for project-authored document names.
