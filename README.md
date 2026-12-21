# OctaP plugin for Claude Code

Connects [Claude Code](https://code.claude.com) to OctaP, the loyalty platform, through the OctaP MCP server
(`https://mcp.octap.biz/mcp`), and teaches Claude OctaP's rules: debug a store's integration from the real
request log, create vouchers and campaigns the way OctaP expects, report on a program, and never make a change
without the user's confirmation.

---

## Tiếng Việt (tóm tắt)

Plugin này kết nối Claude Code với OctaP qua MCP server `https://mcp.octap.biz/mcp` (vẫn là link MCP cũ) và
thêm luật của OctaP để AI làm đúng hơn:

- **Cài đặt:** trong Claude Code, gõ
  `/plugin marketplace add OctaPointees/octap-claude-plugin` rồi `/plugin install octap@octap`. Sau đó gõ `/mcp`,
  chọn `plugin:octap:octap` và đăng nhập bằng tài khoản Google dùng trên console OctaP. Muốn cho AI tạo hoặc
  sửa dữ liệu thì tick **Also allow it to make changes** lúc đăng nhập.
- **Skill** (AI tự dùng khi hợp, hoặc bạn gõ lệnh):
  - `/octap:connect-check`: đang kết nối tổ chức nào, vai trò gì, có được thay đổi không.
  - `/octap:debug-integration`: vì sao API, đăng nhập của khách hoặc webhook lỗi, đọc dữ liệu thật của OctaP,
    sửa ngay trong code.
  - `/octap:vouchers`: tạo voucher, batch, campaign đúng luật ("30 voucher" là batch, "số lượng 20" là một
    voucher).
  - `/octap:owner-report`: báo cáo chương trình cho Owner (điểm, thành viên, voucher, ngân sách).
  - `safe-changes`: luật cho mọi thay đổi: chuẩn bị, cho xem tóm tắt, chỉ xác nhận khi bạn đồng ý, rồi đọc lại.
- **Hook (luật cứng):** trước mỗi lần `confirm_change`, Claude Code luôn hỏi bạn, kể cả khi bạn đã cho phép tự
  động. Sau khi thay đổi, AI được nhắc đọc lại trước khi nói "xong".
- **Link về console:** câu trả lời có link mở đúng trang trên console (thành viên, voucher, batch, campaign,
  request log…), khi MCP server có cấu hình console.
- **Quyền riêng tư:** AI không bao giờ thấy email/SĐT của khách (hiện `[hidden]`), vẫn tìm khách theo email/SĐT được; muốn xem thì mở khách đó trên console. Xem mục [Privacy](#privacy).

---

## Install

In Claude Code:

```
/plugin marketplace add OctaPointees/octap-claude-plugin
/plugin install octap@octap
```

Then run `/mcp`, choose `plugin:octap:octap`, and sign in with the Google account you use on the OctaP
console. Pick the organization. To let Claude prepare and make changes (vouchers, campaigns, API keys,
webhooks…), tick **Also allow it to make changes**; without it, every tool is read-only. A sign-in lasts one
hour.

If you added OctaP before with `claude mcp add … octap`, remove that one (`claude mcp remove octap`) so the
tools aren't offered twice.

**Your own MCP server** (local development): set the plugin's `mcp_url` option with
`/plugin configure octap@octap`, for example `http://localhost:4100/mcp`.

## What it adds

| Component | Name | What it does |
| --- | --- | --- |
| MCP server | `plugin:octap:octap` | OctaP's tools: members, vouchers, batches, campaigns, insights, request log, API keys, webhooks, docs; write tools when allowed |
| Skill | `/octap:connect-check` | Which organization and role you're connected as, and whether changes are allowed |
| Skill | `/octap:debug-integration` | Why API calls, customer sign-in or webhooks fail, from what OctaP actually holds; proposes the fix in your code |
| Skill | `/octap:vouchers` | Vouchers, batches and campaigns with OctaP's rules |
| Skill | `/octap:owner-report` | How the program is doing, budget, members slipping away, what to do next |
| Skill | `safe-changes` | The rules every change follows: prepare, show the summary, confirm on a clear yes, read it again |
| Hook | before `confirm_change` | Claude Code asks you before every change is made, even if you allowed the tool |
| Hook | after `confirm_change` | Reminds Claude that vouchers publish on-chain after OctaP answers, so it reads the change again |

Claude uses a skill when your request matches it; you can also run it by name, with your request after it:
`/octap:vouchers a 50,000 VND voucher for 2,000 points, 100 of them`.

## How a change works

```
You: "Create a 50k voucher for 2,000 points, 100 of them"
  → skill vouchers: one voucher, FIXED_AMOUNT 50000, totalSupply 100
  → create_voucher prepares it: OctaP stores the request and returns a summary (nothing changes yet)
  → Claude shows the summary and asks; you say yes
  → confirm_change → Claude Code asks you to allow it (hook) → OctaP creates the DRAFT, audited as you
  → Claude reads it again and gives you the console link
```

OctaP itself enforces the two steps, the role, and the organization on every call; the skills and hooks make
Claude follow them well.

## Privacy

The plugin holds no data and no secrets. It points Claude Code at the OctaP MCP server, and you sign in with
your own OctaP console account. Tool results go to the model your Claude Code uses, under your Anthropic
account's terms. OctaP never sends that model a customer's or staff member's email or phone number: they read
`[hidden]`, and you open the member in the console to see them. Claude can still find a customer by email or
phone. Every tool call is recorded by OctaP (who, which tool, the outcome) for your organization's
Owner, on the console's **Connected MCP apps** page, where any connection can be signed out.

## Requirements

Claude Code 2.1 or later and an OctaP console account. The hooks run a small `sh` script (macOS, Linux, or
Windows with Git Bash).

## Development

```sh
claude plugin validate .                   # the marketplace
claude plugin validate ./plugins/octap     # the plugin
claude --plugin-dir ./plugins/octap        # run it without installing
```

## License

MIT
