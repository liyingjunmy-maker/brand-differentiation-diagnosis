<div align="center">

# 品牌差异化诊断 Skill

> *「别再问产品有没有差异化，先问有没有人因此改变选择。」*

[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-brand--differentiation--diagnosis-blueviolet)](SKILL.md)
[![skills.sh](https://skills.sh/b/liyingjunmy-maker/brand-differentiation-diagnosis)](https://skills.sh/liyingjunmy-maker/brand-differentiation-diagnosis)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**把一句定位口号，拆成用户、比较对象、选择理由、产品兑现和真实验证。**

[看效果](#效果示例) · [安装](#快速开始) · [触发方式](#触发方式) · [安全边界](#安全边界) · [验证](#验证与测试)

</div>

---

![demo](assets/demo.gif)

<sub>演示 GIF 展示核心诊断链路：先问清楚谁在和谁比较，再判断顾客在意度、竞争区隔、兑现能力与真实选择证据。</sub>

---

## 它解决什么问题

你说自己“更专业、更实战、更懂用户”，但用户买的时候可能根本不是这么比的。

这个 Skill 不帮你堆定位词，也不直接润色 slogan。它先逼你回答：谁会选你？他实际拿你跟谁比？他为什么改选你？这个理由有没有产品、服务和成交证据支撑？

最后它输出的不是一句好听的话，而是一份差异化诊断：当前差异化是否成立，卡在哪一道关，品牌表达和产品动作分别该怎么改。

## 效果示例

输入：

```text
使用 $brand-differentiation-diagnosis 做完整诊断。
对象：给小红书商家用的内容选题陪练服务。
目标用户：月销 10-50 万、自己做内容但团队不专业的小红书店主。
比较对象：代运营、买模板课、自己刷爆款。
选择理由：不是给一堆选题，而是陪店主把选题改到当天能拍。
证据：过去 12 个付费用户里，7 个说选择原因是“比代运营轻、比课程更能落地”，4 个复购。
```

输出会判断：

```markdown
一句话结论：差异化局部成立，优势不在“更懂内容”，而在“把选题改到当天能拍”的陪练交付。

选择理由公式：月销 10-50 万的小红书店主，在比较代运营、模板课和自己刷爆款时，因为你能把选题现场改成当天能拍的脚本，而选择你。

差异化成熟度：75/100｜置信度 B
- 选择现场清晰度：11/15
- 顾客在意度：15/20
- 竞争区隔度：15/20
- 兑现可信度：15/20
- 感知与复述力：11/15
- 选择证据：8/10

策略：已进入“强差异化”下沿，先把小样本证据与交付标准做扎实，不急着扩人群。
```

完整示例见 [examples/xhs-content-coaching-demo.md](examples/xhs-content-coaching-demo.md)。

## 快速开始

本地使用时，把这个目录放进你的 Codex skills 目录，或在当前项目中显式调用：

```text
使用 $brand-differentiation-diagnosis 帮我诊断我的品牌差异化，并先通过提问收集信息。
```

公开发布后可用一行安装：

```bash
npx skills add liyingjunmy-maker/brand-differentiation-diagnosis
```

发布后从公网实测一次安装。

## 触发方式

- 帮我诊断品牌差异化
- 我的产品为什么用户会选？
- 我现在的定位成立吗？
- 我跟竞品比到底差异在哪？
- 帮我看看这个个人 IP 有没有差异化
- 我这个 offer 怎么做出选择理由？
- 先问我问题，再给差异化建议

## 能做什么 / 它会交付什么

| 能力 | 交付物 |
| --- | --- |
| 信息收集 | 目标用户、比较对象、选择理由、产品事实、成交证据 |
| 差异化诊断 | 未成立、弱成立、局部成立、表达不足、兑现不足、品类重构机会 |
| 100 分评分 | 六维差异化成熟度、A/B/C 置信度、证据封顶规则 |
| 策略建议 | 品牌表达、产品 / 服务任务、低成本验证实验 |
| 购买理由草案 | 用户能感知、能比较、能复述的选择理由句 |

## 它和同类有什么不同

| 维度 | 常见定位工具 | 这个 Skill |
| --- | --- | --- |
| 起点 | 品牌想表达什么 | 用户在比较时为什么改变选择 |
| 证据 | 卖点、优势、价值主张 | 产品事实、用户原话、成交、复购、转介绍 |
| 输出 | 定位句或口号 | 现状诊断、100 分六维评分、产品任务、验证实验 |
| 风险控制 | 容易把口号当差异化 | 没有选择证据就标成假设或待验证 |

## 安全边界

- 不处理 logo、视觉识别、命名美化、纯文案润色。
- 不把“我很专业”“用户喜欢我”直接判定为人格 / 信任优势。
- 不把没有证据的说法写成已成立结论。
- 不需要 API key，不调用外部服务，不读取用户未提供的私密资料。
- 信息不足时最多追问两轮；仍不足就输出假设版诊断。

## 文件结构

```text
brand-differentiation-diagnosis/
├── SKILL.md                              # Agent 使用的主流程
├── references/differentiation-framework.md # 四类来源、六维评分、证据规则
├── test-prompts.json                     # 基础验收样例
├── scripts/validate.sh                   # 发布前本地校验
├── examples/xhs-content-coaching-demo.md # 示例输入与输出
├── assets/demo.gif                       # README 演示图
├── assets/demo.tape                      # 可复现录制脚本
├── agents/openai.yaml                    # Codex UI 元数据
└── .claude-plugin/marketplace.json       # Claude plugin marketplace 元数据
```

## 验证与测试

基础校验：

```bash
bash scripts/validate.sh
```

验收 prompt：

```text
使用 $brand-differentiation-diagnosis 帮我看看我的个人 IP 有没有差异化。
```

合格表现：不直接输出完整诊断；先问 4-7 个关键问题，并说明用户可以只回答知道的部分。

## 发布前清单

- [ ] 从公网实测 `npx skills add liyingjunmy-maker/brand-differentiation-diagnosis`。
- [ ] 用真实匿名案例替换或补充当前演示样例。
- [ ] 如需正式 GIF，安装 `vhs` 后运行 `vhs assets/demo.tape` 重新录制。
- [ ] 发布 ClawHub / skills.sh / 其他 registry 前，逐项确认授权。

## 致谢

方法论来自《品牌跟产品的关系》：差异化不是产品里的零件，而是用户在比较时做出的选择。

## License

[MIT](LICENSE)

---

<div align="center">

*让品牌差异化回到用户真正改变选择的那一刻。*

</div>
