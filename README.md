# Netcup 中文实用手册与 2026 优惠码速查 · Netcup Unofficial Guide (CN / EN)

[![Website](https://img.shields.io/badge/Guide-netcupzw.com-00c8be?style=flat-square)](https://netcupzw.com/)
[![Vouchers](https://img.shields.io/badge/Vouchers-Updated%202026-f97316?style=flat-square)](https://netcupzw.com/netcup-coupon/)
[![Speedtest](https://img.shields.io/badge/Global%20Map-vpsmap.cc-2563eb?style=flat-square)](https://vpsmap.cc/)

一份面向中文与全球开发者的 **Netcup（德国老牌高性价比云主机商）** 开源速查手册：涵盖 **免 19% 德国增值税注册清单、VPS vs Root Server (G12 / G12.5) 选购对比、优惠码兑换规则与报错排查、SCP 救援/快照常用操作、账单合约避坑与机房测速参考**。

> An open-source, community-maintained handbook for **Netcup** (German VPS, Root Server G12/G12.5, Webhosting & Domain provider) — covering tax-free registration for non-EU users, voucher mechanics, SCP snapshots/rescue commands, contract cancellation rules, and network benchmarks.

---

## 1. 核心产品线对比 · Product Lineup

| 产品系列 | CPU 类型 | 典型适用场景 | 合约周期 | 参考评测 |
| :--- | :--- | :--- | :---: | :--- |
| **VPS Pico / Nano（1 欧机 / 2 欧机）** | 共享 AMD EPYC | 轻量探针、反代、个人博客、学习测试 | 6 / 12 个月 | [Netcup 1 欧机实测评测](https://netcupzw.com/netcup-vps-review-1-euro-per-month/) |
| **VPS G12 / G12.5（常规 VPS）** | 共享 AMD EPYC | 中小型建站、Docker 服务、自托管应用 | 12 / 24 个月 | [Netcup VPS 综合评测](https://netcupzw.com/netcup-vps-review/) |
| **Root Server G12 / G12.5（RS 1000+）** | **独享 AMD EPYC 核心** | 高负载建站、编译构建、数据库、长期跑满业务 | 12 / 24 个月 | [RS 1000 G12 深度评测](https://netcupzw.com/netcup-g12-root-server-rs1000-review/) |
| **Webhosting 2000 / 4000 / 8000** | 托管面板（Plesk） | 省心 WordPress / 外贸静态与企业站 | 12 个月 | [Netcup 优惠码（含终身 7 折）](https://netcupzw.com/netcup-coupon/) |

- 对比欧洲两大高性价比商家：[Netcup vs Hetzner 全面对比](https://netcupzw.com/netcup-vs-hetzner/)
- 2026 年价格调整对比：[Netcup 2026 年两次涨价新旧价格对比](https://netcupzw.com/netcup-two-price-increases-2026-old-vs-new-pricing/)

---

## 2. 非欧盟 / 中国用户免 19% 增值税注册清单

Netcup 官网默认标价含 **19% 德国增值税（MwSt）**，非欧盟居民可通过免税审核清零税费：

- [ ] **真实资料**：使用真实拼音姓名、真实中国住址与常用邮箱（切勿使用随机假地址）。
- [ ] **干净网络环境**：注册和提交身份审核尽量使用本地原生 IP，降低二次人工审核概率。
- [ ] **付款方式**：支持 PayPal 或国际信用卡（Visa / Mastercard），首次预付验证金额会抵扣首期账单。
- [ ] **完整图文步骤**：详见 [Netcup 免税账号注册保姆级教程（2026）](https://netcupzw.com/2024-how-to-register-netcup-tax-free-account-beginners-guide/)

---

## 3. 优惠码（Voucher）机制与常见报错速查

Netcup 优惠码均为**一次性使用**（先到先得），常见类型包括：新用户 **€5 通用代金券**、**VPS G12.5 免费 1 个月**、**Root Server 免费 1–2 个月**、**Webhosting 终身 30% 循环折扣**。

👉 持续更新的实时可用券汇总：**[Netcup 优惠码最新整理（netcupzw.com/netcup-coupon）](https://netcupzw.com/netcup-coupon/)**

| 常见报错 / 现象 | 原因与解决办法 |
| :--- | :--- |
| `Gutschein wurde bereits eingelöst` | 该一次性码已被其他用户兑换，直接换下一枚新码即可。 |
| 兑换后购物车出现 **2 台服务器** | 机型专属码会自动往购物车添加一台折后机，手动删掉原价那台即可。 |
| 提示 **15 秒限制** / 已有优惠券 | 官方限制每 15 秒只能兑换 1 次，且每个购物车仅允许使用 1 张券。 |
| 购物车价格高于卡片标价 | ① 默认含 19% 增值税（免税通过后清零）；② 免月码对应 12 个月期价而非 24 个月期价；③ 手动指定机房会收附加费，选 `No preference, Europe` 可免除。 |

---

## 4. 机房节点与三网测速参考

- 在线 Looking Glass 与测试 IP：[Netcup Looking Glass 三节点实测](https://netcupzw.com/netcup-looking-glass/)
- 多地区测速页面：[Netcup 服务器速度测试](https://netcupzw.com/netcup-speedtest/)
- 对比全球 30 家公有云与 VPS 机房分布及浏览器端延迟测试：**[全球云服务器与 VPS 机房地图（vpsmap.cc）](https://vpsmap.cc/)**

---

## 5. 合约、账单与避坑铁律（必看）

1. **自动续约陷阱**：大多数 VPS/RS 默认签 6/12/24 个月合约，到期前需提前 31 天在 CCP 后台点击 `Cancel Contract`，否则自动续约。
2. **欧盟 14 天无理由退款**：新购 14 天内可申请全额退款，步骤见 [Netcup 退款与取消合约教程](https://netcupzw.com/how-to-request-refund-and-cancel-order/)。
3. **账单切勿逾期**：逾期可能触发德国催收流程（Inkasso），详见 [Netcup 账单规则详解](https://netcupzw.com/netcup-billing-explained/) 与 [Netcup 避坑指南](https://netcupzw.com/netcup-pitfall-avoidance-guide-responsible-usage/)。
4. **二手 Push 过户**：支持官方账号间转移，参考 [Netcup VPS 转移与 Push 教程](https://netcupzw.com/how-to-transfer-netcup-vps/)。

---

## 6. SCP 后台高频运维速查

- **重装系统 / DD 装机**：[Netcup 重装系统完整教程](https://netcupzw.com/netcup-reinstall-system/)
- **免费快照（Snapshots）**：[Netcup SCP 快照备份与恢复教程](https://netcupzw.com/netcup-scp-snapshots-guide/)
- **新购无法登录排查**：[G12 救援模式排查记录](https://netcupzw.com/netcup-g12-server-login-issue-rescue-mode/)
- **免费网络层防火墙（G12+）**：[Netcup vServer 免费防火墙说明](https://netcupzw.com/netcup-vserver-free-firewall/)
- **域名托管 Cloudflare**：[Netcup 域名接入 Cloudflare DNS 教程](https://netcupzw.com/netcup-domain-cloudflare-dns/)
- **一键新机只读体检脚本（CPU / 内存 / 64MB 磁盘 IO / BBR / 延迟）**：
  ```bash
  bash <(curl -sL https://raw.githubusercontent.com/Jean0222/netcup-promo-codes/main/scripts/netcup-init-check.sh)
  ```

---

## 7. 全年常规促销日历

- **每月最后一个星期二（Last Tuesday）**：常规特惠日，常有翻倍硬盘/免安装费特价机型。
- **复活节（Easter，3–4 月）**：隐藏彩蛋活动，常出现超低价域名与特价 RS/VPS。
- **黑色星期五（Black Friday，11 月底）**：全年力度最大，参考 [Netcup 黑五抢购攻略](https://netcupzw.com/2025-netcup-black-friday-guide/)。
- **圣诞倒计时日历（Advent Calendar，12 月 1–24 日）**：每日解锁不同特价产品。

---

## 8. 相关开源与社区资源

- **Netcup 中文网**：[https://netcupzw.com](https://netcupzw.com/) — 持续更新的 Netcup 评测、教程、涨价跟踪与优惠码汇总
- **全球云服务器机房地图**：[https://vpsmap.cc](https://vpsmap.cc/) — 免费无广的 2D/3D 全球云与 VPS 机房分布及浏览器延迟测试工具
- **LOCN 中文交流论坛**：[https://locn.net](https://locn.net/) — VPS 与服务器、AI 工具与海外数字生活讨论社区

---

## License

MIT License — 欢迎提交 Issue 或 Pull Request 补充最新的 Netcup 实测数据与避坑经验。
