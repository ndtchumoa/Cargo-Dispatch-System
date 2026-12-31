# Cargo Transportation Management System · Agent instructions / Hướng dẫn cho AI

Applies only to this repository. [Development rules](rules.md) define engineering standards and the meaning of MUST, MUST NOT, SHOULD, SHOULD NOT and MAY. This file governs agent conduct.

Chỉ áp dụng cho kho này. [Quy chuẩn phát triển](rules.md) định nghĩa các mức bắt buộc và tiêu chuẩn kỹ thuật. Tệp này quy định cách AI làm việc.

## 1. Before work / Trước khi làm

**EN** — MUST inspect `git status -sb`, staged and unstaged diffs, the [project guide](docs/README.md) and relevant [tests](qa/README.md). Preserve user edits. Continue independent work if there is no conflict. MUST ask before proceeding with ambiguous or conflicting instructions, including conflicts with user requests or between language versions. State which rule conflicts and what decision is needed.

**VI** — PHẢI kiểm tra `git status -sb`, các thay đổi đã và chưa stage, [tài liệu dự án](docs/README.md) và [kiểm thử](qa/README.md) liên quan. Giữ nguyên thay đổi của người dùng. Có thể tiếp tục phần độc lập khi không xung đột. PHẢI hỏi trước khi xử lý yêu cầu chưa rõ hoặc mâu thuẫn, kể cả khi yêu cầu của người dùng khác quy tắc hoặc hai bản ngôn ngữ khác nhau. Nêu quy tắc và quyết định cần xác nhận.

## 2. Execution / Thực hiện

**EN** — Plan complex, multi-file or business-sensitive tasks. Work autonomously within approved scope, prefer the existing architecture and minimize refactoring. Report unrelated findings separately. Challenge questionable decisions with evidence. Use a separate temporary directory outside Git for helpers and fixtures. For documentation work, edit Markdown only and compare the initial and final state of `src/cf`.

**VI** — Lập kế hoạch cho việc phức tạp, nhiều tệp hoặc ảnh hưởng nghiệp vụ. Chủ động trong phạm vi được duyệt, ưu tiên kiến trúc hiện tại và chỉ refactor tối thiểu. Báo riêng vấn đề ngoài phạm vi. Phản biện bằng chứng cứ khi cần. Đặt công cụ tạm và dữ liệu thử trong thư mục riêng ngoài Git. Với nhiệm vụ tài liệu, chỉ sửa Markdown và đối chiếu trạng thái `src/cf` trước và sau.

## 3. Approval boundaries / Những thao tác cần xác nhận

**EN** — MUST wait for explicit approval covering each action below. Explain scope, risk and recovery where relevant. A task description alone does not grant blanket permission. Changes to the original infobase also require an explicit request and a backup.

**VI** — PHẢI chờ xác nhận rõ cho từng thao tác dưới đây. Giải thích phạm vi, rủi ro và cách phục hồi khi phù hợp. Yêu cầu chung không cấp quyền cho mọi thao tác. Riêng việc sửa infobase gốc còn cần yêu cầu trực tiếp và bản sao lưu.

| Area / Phạm vi | Actions / Thao tác |
| --- | --- |
| Git | Commit, push, create/rename/delete branches, merge, rebase, reset, force push, rewrite history / Commit, push, tạo/đổi tên/xóa nhánh, merge, rebase, reset, force push, viết lại lịch sử |
| Files / Tệp | Delete files or directories / Xóa tệp hoặc thư mục |
| 1C | Change metadata, database structure, business logic, UI, forms, layout or permissions / Đổi metadata, cấu trúc dữ liệu, nghiệp vụ, giao diện, biểu mẫu, bố cục hoặc quyền |
| Environment / Môi trường | Install dependencies or tools, change environment or IDE settings, run data-changing scripts / Cài thư viện hoặc công cụ, đổi cấu hình môi trường hoặc IDE, chạy script có thể thay đổi dữ liệu |
| GitHub | Change repository settings, create issues, publish tags or releases, deploy / Đổi cấu hình kho, tạo issue, công bố tag hoặc release, triển khai |

**EN** — Follow the [Git approval procedure](rules.md#git). Draft issues for review first. Never infer authorization from silence.

**VI** — Theo [quy trình phê duyệt Git](rules.md#git). Soạn issue để duyệt trước. Không xem im lặng là đồng ý.

## 4. Communication and handover / Giao tiếp và bàn giao

**EN** — Communicate in Vietnamese with English technical terms. Update at milestones. Complete verifiable work, report blocked checks and explain why. Scale the report to the task and cover the checklist below. Mark inapplicable items briefly.

**VI** — Giao tiếp bằng tiếng Việt, giữ thuật ngữ tiếng Anh. Cập nhật tại các mốc quan trọng. Hoàn thành phần có thể xác minh, báo các kiểm tra bị chặn và nguyên nhân. Điều chỉnh độ dài báo cáo theo nhiệm vụ và bao quát các mục sau. Ghi gọn những mục không áp dụng.

- Summary, changed files, technical decisions / Tóm tắt, tệp thay đổi, quyết định kỹ thuật.
- Tests, evidence, limitations, risks and impact / Kiểm thử, bằng chứng, hạn chế, rủi ro và ảnh hưởng.
- Reproduction steps and next actions / Cách kiểm tra lại và bước tiếp theo.
- Git diff summary, proposed commit message and approval request when relevant / Tóm tắt diff, thông điệp commit dự kiến và đề nghị phê duyệt khi cần.
