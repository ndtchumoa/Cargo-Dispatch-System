# Development rules / Quy chuẩn phát triển

Cargo Transportation Management System · [Agent conduct / Hành vi AI](AGENTS.md) · [Git](#git) · [Naming / Đặt tên](#naming) · [BSL](#bsl) · [QA](#qa) · [Documentation / Tài liệu](#documentation) · [Release / Phát hành](#release)

## Authority / Phạm vi

**EN** — Both languages carry equal weight. MUST and MUST NOT are binding, SHOULD and SHOULD NOT indicate strong recommendations, MAY indicates an option. Each subject has one owner. Resolve conflicts with the project owner before acting. Code describes current behavior, approved requirements and decisions describe intent. Flag discrepancies rather than silently changing either.

**VI** — Hai ngôn ngữ có giá trị ngang nhau. PHẢI và KHÔNG ĐƯỢC là bắt buộc, NÊN và KHÔNG NÊN là khuyến nghị mạnh, CÓ THỂ là tùy chọn. Mỗi chủ đề có một nguồn chính. Hỏi chủ dự án khi có mâu thuẫn trước khi thực hiện. Mã phản ánh hành vi hiện tại, yêu cầu và quyết định đã duyệt mô tả mục tiêu. Báo sai khác để xử lý có chủ đích.

| Subject / Chủ đề | Source / Nguồn chính |
| --- | --- |
| Agent authority / Quyền hạn AI | [AGENTS.md](AGENTS.md) |
| Engineering / Quy chuẩn kỹ thuật | This document / Tài liệu này |
| Requirements and decisions / Yêu cầu và quyết định | Approved specifications and ADRs when available / Đặc tả và ADR đã duyệt khi có |
| Domain and metadata / Nghiệp vụ và metadata | [Rules](docs/business/business_rules.md) · [Data](docs/technical/data_dictionary.md) · [Roles](docs/technical/permissions.md) |
| Scope and plans / Phạm vi và kế hoạch | [Proposal](docs/project/proposal.md) · [Roadmap](docs/project/roadmap.md) |
| Quality / Chất lượng | [Cases](qa/test_plan.md) · [Results](qa/test_results.md) · GitHub Issues |

## Git

### Branches and review / Nhánh và xét duyệt

**EN** — Use short-lived branches from `main` for features, fixes, refactoring and large changes. Use `<type>/<short-description>` in kebab-case, e.g. `docs/project-guidelines`. Require a pull request for business, architecture or cross-component changes. Default to squash and merge. Branch operations and merges require [approval](AGENTS.md). History rewrites require an explicit request, risk explanation and recovery plan.

**VI** — Tạo nhánh ngắn hạn từ `main` cho tính năng, sửa lỗi, refactor và thay đổi lớn. Dùng `<type>/<short-description>` dạng kebab-case như `docs/project-guidelines`. PHẢI mở pull request khi ảnh hưởng nghiệp vụ, kiến trúc hoặc nhiều thành phần. Mặc định squash and merge. Thao tác nhánh và hợp nhất cần [phê duyệt](AGENTS.md). Viết lại lịch sử cần yêu cầu rõ, giải thích rủi ro và phương án phục hồi.

### Commits and approval / Commit và phê duyệt

**EN** — One logical purpose per commit. Stage only explicit paths or hunks. MUST NOT use `git add .`. Review staged content separately. English imperative header, lowercase start of description, no final period, maximum 72 characters including scope. Include a body for complex, cross-component changes or when rationale matters. Separate optional sections by blank lines.

**VI** — Mỗi commit có một mục đích độc lập. Chỉ stage đường dẫn hoặc đoạn thay đổi đã chỉ định. KHÔNG ĐƯỢC dùng `git add .`. Kiểm tra riêng nội dung đã stage. Tiêu đề tiếng Anh, động từ mệnh lệnh, đầu mô tả viết thường, không chấm cuối, tối đa 72 ký tự kể cả phạm vi. Viết phần thân khi phức tạp, ảnh hưởng nhiều thành phần hoặc cần giải thích lý do. Phân tách các phần bằng dòng trống.

```text
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

- Types / Loại: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`, `release`.
- Optional scopes / Phạm vi tùy chọn: `enterprise`, `customer-service`, `dispatching`, `shipment-tracking`, `finance`, `order`, `assignment`, `waybill`, `invoice`, `freight-rates`, `returns`, `metadata`, `forms`, `registers`, `reports`, `roles`, `config`, `scripts`, `repo`, `ci`, `readme`, `docs`, `qa`, `rules`, `changelog`.
- Valid / Đúng: `fix(invoice): prevent duplicate billing`.
- Invalid / Sai: `fix(invoices): Fixed duplicate billing.` (scope, tense, punctuation / phạm vi, thì, dấu câu).

**EN** — Before commit or push, MUST present current branch, target branch and remote, added/modified/deleted/renamed paths, diff summary, full message, test results and gaps, risks, impact and sensitive or unrelated files. Explicit approval may cover both actions in one request. Commit approval alone excludes push. Reconfirm any change in content or message.

**VI** — Trước commit hoặc push, PHẢI nêu nhánh hiện tại, nhánh đích và remote, tệp thêm/sửa/xóa/đổi tên, tóm tắt diff, thông điệp đầy đủ, kết quả và phần chưa kiểm thử, rủi ro, ảnh hưởng, tệp nhạy cảm hoặc ngoài phạm vi. Có thể xin duyệt chung cả hai thao tác. Duyệt riêng commit không bao gồm push. Nội dung hoặc thông điệp thay đổi phải xin duyệt lại.

### GitHub

**EN** — Write issues and PRs in English. Describe the issue directly and classify by label. Use the commit header format for PR titles. Include summary, motivation, changes, linked issues, tests, evidence, risks and impact, breaking changes, migration, rollback and checklist as applicable.

**VI** — Viết issue và PR bằng tiếng Anh. Tiêu đề issue mô tả trực tiếp vấn đề, phân loại bằng nhãn. Tiêu đề PR theo định dạng commit. Khi phù hợp, nêu tóm tắt, lý do, thay đổi, issue liên quan, kiểm thử, bằng chứng, rủi ro và ảnh hưởng, thay đổi mất tương thích, chuyển đổi, phục hồi và danh sách kiểm tra.

## Naming

**EN** — Use descriptive English technical names. Apply to new work. Preserve existing identifiers, record deviations for a separately approved refactor. For example, legacy `Customer` stays unchanged even though new catalogs use plural nouns.

**VI** — Dùng tên kỹ thuật tiếng Anh rõ nghĩa. Áp dụng cho thành phần mới. Giữ định danh hiện tại, ghi nhận ngoại lệ cho đợt refactor được duyệt riêng. Ví dụ giữ `Customer` dù danh mục tạo mới dùng số nhiều.

| Item / Thành phần | Convention / Quy ước | Example / Ví dụ |
| --- | --- | --- |
| Files, folders / Tệp, thư mục | Descriptive snake_case, no numeric prefix for ordinary docs / snake_case mô tả, tài liệu thường không đánh số | `business_rules.md`, `test_evidence` |
| Exceptions / Ngoại lệ | Tool conventions and Designer exports / Tên chuẩn của công cụ và bản xuất Designer | `README.md`, `AGENTS.md`, `LICENSE`, `.gitignore`, `src/cf` |
| Catalogs, tabular sections / Danh mục, bảng con | Plural PascalCase / PascalCase số nhiều | `Customers`, `Orders` |
| Documents, enums, roles / Chứng từ, kiểu liệt kê, vai trò | Singular PascalCase / PascalCase số ít | `Order`, `VehicleStatus`, `Dispatcher` |
| Attributes, dimensions, resources, enum values, constants, session parameters, options / Thuộc tính, chiều, tài nguyên, giá trị liệt kê, hằng, tham số phiên, tùy chọn | PascalCase | `DeclaredValue`, `AllowReturns`, `CurrentStaff` |
| Registers and reports / Sổ và báo cáo | Domain meaning, metric by dimension where useful / Theo nghiệp vụ, chỉ số theo chiều nếu phù hợp | `ShipmentStatusByPoint`, `RevenueByRoute` |
| Common modules / Mô-đun chung | Domain + responsibility + context where needed / Nghiệp vụ + trách nhiệm + ngữ cảnh nếu cần | `OrderServicesServer`, `RouteValidation` |
| Variables, arguments, loops / Biến, tham số, vòng lặp | PascalCase, meaningful loop names / Tên thể hiện nội dung | `TotalWeight`, `OrderLine`, `Index` |
| Functions, procedures, commands / Hàm, thủ tục, lệnh | Verb first / Động từ đứng đầu | `CalculateShippingFee`, `RegisterPayment` |
| Boolean | Is, Has, Can, Should, Allow, Requires | `HasActiveAssignment` |
| Forms, event handlers / Biểu mẫu, xử lý sự kiện | Designer conventions / Theo Designer | `DocumentForm`, `BeforeWrite`, `RouteOnChange` |
| Controls / Thành phần UI | Bound field name or descriptive suffix / Tên trường liên kết hoặc hậu tố mô tả | `ShippingFee`, `PaymentGroup` |
| Labels, captions, synonyms / Nhãn, tiêu đề, tên hiển thị | English sentence case / Tiếng Anh, viết hoa đầu câu | Shipping fee |
| Query aliases, temporary tables / Bí danh, bảng tạm | Descriptive PascalCase and Temp prefix for temporary tables / PascalCase và tiền tố Temp cho bảng tạm | `OrderDoc`, `TempActiveOrders` |
| Document IDs / Mã định danh | Two digits / Hai chữ số | `FR-01`, `NFR-01`, `UC-01`, `BR-01`, `TC-01`, `BUG-01` |

**EN** — Avoid metadata type prefixes such as `DocOrder`. Use suffixes only to distinguish meanings, e.g. `OrderRef` and `OrderObject`. Module responsibilities include Rules, Services, Validation, Queries, Integration, Printing and Utilities. Preserve uppercase approved abbreviations below.

**VI** — Tránh tiền tố loại metadata như `DocOrder`. Chỉ thêm hậu tố khi cần phân biệt nghĩa như `OrderRef` và `OrderObject`. Trách nhiệm mô-đun gồm Rules, Services, Validation, Queries, Integration, Printing và Utilities. Giữ chữ hoa cho danh sách viết tắt sau.

```text
ID UUID API URL HTTP HTTPS JSON XML SQL UI PDF CSV GPS QR COD VAT ERP TMS
```

## BSL

### Design / Thiết kế

**EN** — Prioritize correctness, data integrity, security, maintainability and then performance. Keep solutions simple, share repeated rules, separate concerns and give each unit one purpose. Fail early on missing prerequisites, use least privilege and make effects explicit. Design for extension without implementing speculative features. Avoid circular dependencies. Export only methods called from outside.

**VI** — Ưu tiên tính đúng đắn, toàn vẹn dữ liệu, bảo mật, khả năng bảo trì rồi hiệu năng. Giữ giải pháp đơn giản, dùng chung quy tắc lặp lại, tách trách nhiệm và giao mỗi đơn vị một mục đích. Dừng sớm khi thiếu điều kiện, dùng quyền tối thiểu và nêu rõ tác động. Thiết kế dễ mở rộng, chỉ làm chức năng có nhu cầu. Hạn chế phụ thuộc vòng. Chỉ Export phương thức gọi từ bên ngoài.

| Module | Responsibility / Trách nhiệm |
| --- | --- |
| Form | UI, previews and immediate feedback / Giao diện, xem trước, phản hồi tức thời |
| Object | Lifecycle, validation and writes / Vòng đời, kiểm tra và ghi đối tượng |
| Manager | Type-level operations, queries and initialization / Thao tác cấp loại, truy vấn và khởi tạo |
| Common | Independent domain responsibility or shared logic / Nhóm nghiệp vụ độc lập hoặc logic dùng chung |
| Session, managed application | Session parameters and application events respectively / Tham số phiên và sự kiện ứng dụng tương ứng |
| Command, record set | Command orchestration and register record checks / Điều phối lệnh và kiểm tra tập bản ghi |
| Event subscription | Coordinate object events / Phối hợp sự kiện giữa đối tượng |

**EN** — Edit in one place at a time. Export Designer changes to a temporary directory and compare first. Load editor changes into a development copy before re-export. Preserve UUIDs, metadata, forms, permissions, encoding and line endings outside the approved change.

**VI** — Mỗi lần chỉ chỉnh ở một nơi. Xuất thay đổi từ Designer vào thư mục tạm để so sánh trước. Nạp thay đổi từ trình soạn thảo vào bản phát triển trước khi xuất lại. Bảo toàn UUID, metadata, biểu mẫu, quyền, mã hóa và xuống dòng ngoài phạm vi được duyệt.

### Readability / Khả năng đọc

**EN** — Use tabs displayed as four spaces and a 120-character line limit except for indivisible strings, URLs and generated code. Prefer methods under 50 lines, review for refactoring above 80. Prefer at most three nesting levels and early returns. Group related methods with meaningful nonempty `#Region` blocks. Name or configure business values. Obvious literals are acceptable.

**VI** — Dùng tab rộng bốn khoảng trắng, tối đa 120 ký tự mỗi dòng, trừ chuỗi không thể tách, URL và mã sinh tự động. Ưu tiên phương thức dưới 50 dòng, xem xét refactor khi vượt 80 dòng. Nên lồng tối đa ba cấp và trả về sớm. Dùng `#Region` có nội dung theo trách nhiệm. Đặt tên hoặc cấu hình giá trị nghiệp vụ. Có thể dùng trực tiếp giá trị hiển nhiên.

**EN** — Comments MUST be in English. Document exported methods, complex rules and important algorithms. Include purpose, parameter types, result, exceptions, side effects, preconditions, examples and rule IDs when relevant. Explain complexity for algorithms, batches, significant loops and costly queries. Distinguish query count from database execution cost. MUST NOT use TODO, FIXME or NOTE markers in code. Track pending work in issues.

**VI** — Comment PHẢI viết bằng tiếng Anh. Viết tài liệu cho phương thức Export, quy tắc phức tạp và thuật toán quan trọng. Nêu mục đích, kiểu tham số, kết quả, ngoại lệ, tác động, điều kiện, ví dụ và mã quy tắc khi phù hợp. Giải thích độ phức tạp của thuật toán, xử lý lô, vòng lặp lớn và truy vấn tốn tài nguyên. Phân biệt số truy vấn với chi phí thực thi. KHÔNG ĐƯỢC dùng dấu TODO, FIXME hoặc NOTE trong mã. Quản lý việc còn lại bằng issue.

### Runtime / Thực thi

| Topic / Chủ đề | English | Tiếng Việt |
| --- | --- | --- |
| Client and server | Keep interaction on the client. Run queries, business calculations and writes on the server. Prefer `&AtServerNoContext` when form state is unnecessary. Batch calls. | Client tương tác, server truy vấn, tính nghiệp vụ và ghi. Ưu tiên `&AtServerNoContext` khi không cần ngữ cảnh form. Gom lời gọi theo lô. |
| Validation | Validate early and again at write time. Collect independent errors. Use field-bound `UserMessage` and `Cancel = True` on rejection. | Kiểm tra sớm và kiểm tra lại khi ghi. Gom lỗi độc lập. Gắn `UserMessage` vào trường và đặt `Cancel = True` khi từ chối. |
| Errors | Give actionable English sentence-case messages. Raise when execution cannot continue. Log sanitized technical errors and handle or rethrow. Never swallow exceptions. | Thông báo tiếng Anh viết hoa đầu câu, hướng dẫn khắc phục. Dùng Raise khi không thể tiếp tục. Ghi lỗi kỹ thuật đã lọc rồi xử lý hoặc phát sinh lại. Không bỏ qua ngoại lệ. |
| Queries | Uppercase keywords, meaningful aliases, `SetParameter()` for inputs. Select required fields, filter early, prefer sets over queries in loops. Justify temporary tables. | Viết hoa từ khóa, đặt bí danh rõ nghĩa, truyền đầu vào qua `SetParameter()`. Chọn trường cần thiết, lọc sớm, xử lý theo tập hợp thay cho truy vấn trong vòng lặp. Giải thích khi dùng bảng tạm. |
| Access | References for identity, queries for bulk reads, `GetObject()` for object operations. Measure before complex optimization. | Dùng tham chiếu cho định danh, truy vấn để đọc hàng loạt, `GetObject()` để thao tác đối tượng. Đo trước khi tối ưu phức tạp. |
| Transactions | Open explicit transactions only for atomic work outside existing coverage. The owner commits or rolls back on failure. Keep them short, avoid nesting and external calls, prohibit UI interaction. | Chỉ mở giao dịch tường minh cho nhóm thao tác cần nguyên tử ngoài phạm vi giao dịch có sẵn. Bên mở chịu trách nhiệm commit hoặc rollback khi lỗi. Giữ ngắn, tránh lồng và gọi bên ngoài, cấm tương tác UI. |
| Concurrency | Analyze competing writes, lock appropriate resources and recheck inside the transaction. Retries, events and dependent document creation MUST be idempotent. | Phân tích tranh chấp, khóa tài nguyên phù hợp và kiểm tra lại trong giao dịch. Gọi lại, xử lý sự kiện và tạo chứng từ liên quan PHẢI tránh tác động trùng. |
| Security | Combine roles, record restrictions and server checks. Verify caller before elevation, justify and minimize privileged scope, restore previous mode on all exits. | Kết hợp vai trò, giới hạn bản ghi và kiểm tra server. Kiểm tra người gọi trước khi nâng quyền, giải thích lý do, giới hạn phạm vi và khôi phục quyền cũ trên mọi đường thoát. |
| Data | Separate environment settings. Never hardcode secrets or commit credentials. Keep private data out of logs. Use synthetic test data and redact evidence. | Tách cấu hình môi trường. Không ghi bí mật trực tiếp vào mã hoặc đưa thông tin đăng nhập vào Git. Loại dữ liệu riêng tư khỏi log. Dùng dữ liệu giả và che thông tin trong bằng chứng. |

## QA

### Planning / Lập kế hoạch

**EN** — Define acceptance criteria first. Complete cases during development. Update tests for features, bug fixes, business rules, data-affecting metadata, roles, formulas, posting, transactions, uncovered boundaries and UI workflow changes. Start with manual checks and automate repeatable technical and business checks. Encourage test-first work for independent logic, algorithms and regressions.

**VI** — Xác định tiêu chí nghiệm thu trước, hoàn thiện ca thử trong quá trình phát triển. Cập nhật ca khi thêm chức năng, sửa lỗi, đổi nghiệp vụ, metadata ảnh hưởng dữ liệu, quyền, công thức, ghi sổ, giao dịch, biên chưa kiểm tra hoặc luồng UI. Ưu tiên thủ công, tự động hóa kiểm tra kỹ thuật và nghiệp vụ lặp lại. Khuyến khích viết kiểm thử trước cho logic độc lập, thuật toán và hồi quy.

**EN** — Select by impact from static analysis, syntax/configuration, unit, integration, functional, end-to-end, regression, boundary, negative, permission, concurrency, performance, integrity, recovery and user acceptance tests. Cover valid and invalid input, extrema, both sides of boundaries, null, undefined, empty references, duplicates, deletion marks, wrong states, missing links, volume and concurrent writes.

**VI** — Chọn theo ảnh hưởng từ phân tích tĩnh, cú pháp/cấu hình, đơn vị, tích hợp, chức năng, xuyên suốt, hồi quy, biên, tình huống sai, quyền, đồng thời, hiệu năng, toàn vẹn, phục hồi và nghiệm thu người dùng. Xét dữ liệu đúng và sai, cực trị, hai phía và đúng biên, null, undefined, tham chiếu rỗng, trùng, đánh dấu xóa, sai trạng thái, thiếu liên kết, khối lượng lớn và ghi đồng thời.

**EN** — Separate original, development and test infobases outside Git. Use OS temporary storage for short tasks. Combine small controlled fixtures with fixed-seed generation and reset independent cases to known states. Follow the [QA record format](qa/README.md).

**VI** — Tách infobase gốc, phát triển và kiểm thử ngoài Git. Dùng thư mục tạm hệ điều hành cho việc ngắn hạn. Kết hợp bộ mẫu nhỏ có kiểm soát với dữ liệu sinh từ seed cố định, khôi phục trạng thái xác định trước từng ca độc lập. Theo [mẫu ghi nhận QA](qa/README.md).

### Checks / Kiểm tra

- **EN** — Review diff, scope, secrets, naming, formatting and `git diff --check`. For code, check syntax, CheckConfig, BSL Language Server when available, metadata references, unused code, exceptions, transactions and privileged mode. No new warnings. Fix serious findings within scope and record pre-existing warnings.
- **VI** — Kiểm tra diff, phạm vi, bí mật, tên, định dạng và `git diff --check`. Với mã, kiểm tra cú pháp, CheckConfig, BSL Language Server khi có, tham chiếu metadata, mã không dùng, ngoại lệ, giao dịch và đặc quyền. Không thêm cảnh báo mới. Xử lý lỗi nghiêm trọng trong phạm vi và ghi nhận cảnh báo cũ.
- **EN** — For Markdown, check links, paths, formatting, spelling, terms, consistency, code accuracy, Mermaid syntax and unchanged `src/cf`. Include untracked documents.
- **VI** — Với Markdown, kiểm tra liên kết, đường dẫn, định dạng, chính tả, thuật ngữ, tính nhất quán, độ khớp với mã, cú pháp Mermaid và bảo toàn `src/cf`. Kiểm tra cả tệp mới chưa được Git theo dõi.
- **EN** — Reproduce bugs, fix, retest and add regression coverage. Retest affected dependencies after code, metadata or rule changes. Run the full applicable suite before release.
- **VI** — Tái hiện lỗi, sửa, thử lại và thêm ca hồi quy. Sau thay đổi mã, metadata hoặc quy tắc, kiểm tra lại phần phụ thuộc bị ảnh hưởng. Chạy toàn bộ ca áp dụng trước phát hành.
- **EN** — Check for duplicate waybills, overloads, vehicle/staff conflicts, illegal transitions, duplicate or premature invoices, wrong balances, partial writes, mismatched links, paid invoice edits, repeated effects and unauthorized access. Reconcile rejected writes. Monetary changes require an approved worked example checked against documents, prints and reports.
- **VI** — Kiểm tra vận đơn trùng, quá tải, xung đột xe/nhân viên, sai trình tự, hóa đơn trùng hoặc lập sớm, sai số dư, ghi dở dang, lệch liên kết, sửa hóa đơn đã trả, tác động lặp và truy cập trái quyền. Đối chiếu sau lần ghi bị chặn. Thay đổi tiền cần ví dụ tính tay được duyệt và đối chiếu chứng từ, bản in, báo cáo.

### Completion / Hoàn thành

**EN** — Require acceptance criteria, conventions, applicable checks and regression tests, no syntax/configuration errors or severe in-scope defects, updated documentation, reviewed diff, no unrelated changes or secrets, recorded outcomes and limitations. Record mandatory unavailable checks as Blocked with cause. A separately approved commit does not imply completion. Exceptions require explicit approval, recorded reasons and risk.

**VI** — Cần đạt tiêu chí nghiệm thu, quy chuẩn, kiểm tra và hồi quy áp dụng, không có lỗi cú pháp/cấu hình hay lỗi nghiêm trọng trong phạm vi, tài liệu đã cập nhật, diff đã rà soát, không có thay đổi ngoài phạm vi hoặc bí mật, đã ghi kết quả và hạn chế. Kiểm tra bắt buộc bị chặn ghi Blocked và nguyên nhân. Commit được duyệt riêng không đồng nghĩa hoàn thành. Ngoại lệ cần phê duyệt rõ, ghi lý do và rủi ro.

### Measurement and defects / Đo lường và lỗi

**EN** — Measure rule, use-case and risk coverage. Before release require executed coverage of all critical rules, all core flows and at least 90% of in-scope requirements. Report pass rate separately. Store sanitized evidence for Critical and High cases, defects and acceptance by version and case. Prefer small, necessary files in Git.

**VI** — Đo bao phủ theo quy tắc, ca sử dụng và rủi ro. Trước phát hành phải kiểm thử 100% quy tắc quan trọng, 100% luồng chính và ít nhất 90% yêu cầu trong phạm vi. Báo riêng tỷ lệ đạt. Lưu bằng chứng đã lọc cho ca Critical, High, lỗi và nghiệm thu theo phiên bản và mã ca. Ưu tiên tệp nhỏ, cần thiết trong Git.

**EN** — Scale workloads by operation and Training limits. Establish a baseline before setting targets. Record execution time, mean, median, p95, query and server call counts, memory when measurable, throughput and error rate where relevant. Track defects in GitHub Issues. Use the [QA guide](qa/README.md) for labels and transitions.

**VI** — Chọn quy mô theo nghiệp vụ và giới hạn bản Training. Đo mốc ban đầu trước khi đặt ngưỡng. Khi phù hợp, ghi thời gian thực thi, trung bình, trung vị, p95, số truy vấn và lần gọi server, bộ nhớ khi đo được, thông lượng và tỷ lệ lỗi. Quản lý lỗi bằng GitHub Issues. Xem [hướng dẫn QA](qa/README.md) về nhãn và trạng thái.

## Documentation

**EN** — Update affected documents in the same task. Keep About in English. Match [Project Cost Control](https://github.com/ndtchumoa/Project-Cost-Control) and related repositories for the Vietnamese README. Use the English project title, bold summary, quick links separated by ·, context, verified highlights, features, results, local setup and links to documentation and source structure. Use the strongest available genuine image. Avoid decorations, filler, inflated claims, unnecessary badges or HTML.

**VI** — Cập nhật tài liệu liên quan trong cùng nhiệm vụ. About viết tiếng Anh. README tiếng Việt theo [Project Cost Control](https://github.com/ndtchumoa/Project-Cost-Control) và các kho cùng tài khoản. Dùng tên dự án tiếng Anh, mô tả in đậm, liên kết nhanh ngăn bằng ·, bối cảnh, điểm nổi bật đã xác minh, chức năng, kết quả, cách chạy, tài liệu và cấu trúc mã. Ưu tiên ảnh thật có giá trị minh chứng cao nhất. Tránh trang trí, nội dung giữ chỗ, phóng đại, badge hay HTML thừa.

**EN** — Write these two policy files in English then Vietnamese per section. Use precise Vietnamese for other project documents, including QA and guides. Adapt to the audience, explain the English term at first use and preserve identifiers. Use UTF-8, final newline, one H1, consecutive heading levels, sentence case, language-tagged fences, inline code for identifiers, structured tables, meaningful alt text, relative internal links and absolute external URLs. Avoid trailing whitespace. Verify GitHub rendering.

**VI** — Hai tệp quy chuẩn viết tiếng Anh rồi tiếng Việt theo từng mục. Tài liệu dự án còn lại, gồm QA và hướng dẫn, dùng tiếng Việt chính xác, điều chỉnh theo độc giả, giải thích thuật ngữ tiếng Anh ở lần đầu và giữ nguyên định danh. Dùng UTF-8, xuống dòng cuối tệp, một H1, tiêu đề tuần tự viết hoa đầu câu, khối mã ghi ngôn ngữ, mã nội dòng cho định danh, bảng có cấu trúc, mô tả ảnh rõ nghĩa, liên kết nội bộ tương đối và URL ngoài tuyệt đối. Tránh khoảng trắng cuối dòng. Kiểm tra hiển thị GitHub.

**EN** — Use Mermaid where useful for context, architecture, ERD, use cases, activities, sequences, states, data flow or deployment. Keep business labels Vietnamese and identifiers English. Only use real screenshots. Annotations and redaction are allowed. Use front matter only as needed for specifications, decisions and acceptance. Mark replaced or outdated material before approved removal.

**VI** — Dùng Mermaid khi cần minh họa bối cảnh, kiến trúc, ERD, ca sử dụng, hoạt động, trình tự, trạng thái, luồng dữ liệu hoặc triển khai. Nhãn nghiệp vụ tiếng Việt, định danh tiếng Anh. Chỉ dùng ảnh chụp thật, có thể chú thích và che dữ liệu. Chỉ dùng metadata đầu tệp khi cần trong đặc tả, quyết định và nghiệm thu. Đánh dấu tài liệu lỗi thời hoặc bị thay thế trước khi xin duyệt xóa.

- Status / Trạng thái: Implemented, Verified, Proposed, Pending confirmation, Deprecated, Superseded.
- Dates and time / Ngày giờ: `YYYY-MM-DD`, ISO 8601 with offset where needed / kèm múi giờ khi cần.
- Units / Đơn vị: kg, km, ms, s, min, h, VND.
- Git hashes / Mã Git: unique, at least 7 characters / duy nhất, tối thiểu 7 ký tự.

## Release

**EN** — Use Semantic Versioning. Initial target `0.9.0`, tag `v0.9.0`, evidence folder `v0_9_0`. Major for incompatibility, minor for compatible features, patch for compatible fixes. Update the English [changelog](changelog.md) for meaningful changes using Keep a Changelog categories. Only track exported configuration and required resources under `src/cf`. Keep .dt, .cf, .1CD and backups outside Git.

**VI** — Dùng phiên bản ngữ nghĩa. Mốc đầu dự kiến `0.9.0`, tag `v0.9.0`, thư mục bằng chứng `v0_9_0`. Tăng major khi mất tương thích, minor cho tính năng tương thích, patch cho sửa lỗi tương thích. Cập nhật [lịch sử](changelog.md) tiếng Anh theo Keep a Changelog khi có thay đổi đáng kể. Trong `src/cf` chỉ lưu cấu hình xuất và tài nguyên cần thiết. Đặt .dt, .cf, .1CD và bản sao lưu ngoài Git.

**EN** — A release MUST pass CheckConfig and all relevant tests, meet coverage goals, have no known severe defects, current README, documentation and changelog, verified backup, clean tree and explicit owner approval. Demonstrate a clean clone, empty infobase import, database update, CheckConfig, sample data setup and both [smoke paths](qa/README.md). Assemble the [handover package](docs/README.md).

**VI** — Phát hành PHẢI đạt CheckConfig, mọi kiểm thử liên quan và mục tiêu bao phủ, không còn lỗi nghiêm trọng đã biết, README, tài liệu và lịch sử đã cập nhật, bản sao lưu đã kiểm tra, working tree sạch và chủ dự án phê duyệt rõ. Chứng minh khả năng clone sạch, nạp vào infobase trống, cập nhật dữ liệu, chạy CheckConfig, dựng dữ liệu mẫu và thực hiện cả hai [luồng thử nhanh](qa/README.md). Chuẩn bị [hồ sơ bàn giao](docs/README.md).
