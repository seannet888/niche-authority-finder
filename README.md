# Niche Authority Finder

一个基于 Peter Thiel 垄断理论的利基市场发现工具，帮助创业者、营销机构老板和企业家找到主导的细分定位。

## 版本

v1.2.0

## 功能特点

- 🔍 **6 步工作流**：从访谈到交付的完整流程
- 📊 **5 维度评分**：专一性、规模、热情、变现、竞争
- 🌐 **真实搜索验证**：自动调用搜索引擎验证市场需求
- 📝 **完整交付物**：内容主题地图、变现项目、读者画像等
- 🌍 **双语支持**：中英文自动切换

## 安装

将本文件夹放入 OpenClaw 的 skills 目录：

```bash
cp -r niche-authority-finder ~/.openclaw/skills/
```

## 使用方法

在 OpenClaw 中使用以下触发词：

**中文：**
- "找到我的细分市场"
- "红海市场"
- "利基市场判断"
- "帮我找细分"
- "垄断细分"

**English：**
- "find my niche"
- "I am stuck in a red ocean"
- "help me pick a niche"
- "niche authority"
- "dominate a niche"

## 工作流程

1. **领域访谈** - 了解用户的专业背景和技能
2. **交叉分析** - 生成 3-5 个利基候选
3. **搜索验证** - 自动搜索验证市场需求
4. **评分排名** - 5 维度评分表
5. **深度分析** - 完整的内容策略和变现方案
6. **自我验证** - 4 项检查确保质量

## 文件结构

```
niche-authority-finder/
├── SKILL.md                      # 主指令文件
├── README.md                     # 说明文档
├── .gitignore                    # Git 忽略文件
├── references/
│   ├── domain-intersection-method.md    # 领域交叉方法
│   ├── scoring-rubric.md                # 评分标准
│   ├── search-validation-guide.md       # 搜索验证指南
│   └── thiel-monopoly-framework.md      # Thiel 垄断框架
└── scripts/
    └── search.sh                   # 搜索测试脚本
```

## 许可证

MIT License

## 更新日志

### v1.2.0 (2026-04-01)
- ✅ 使用平台原生 web_search 工具
- ✅ 简化调用语法
- ✅ 添加高级搜索运算符示例

### v1.1.0 (2026-04-01)
- ✅ 支持 multi-search-engine (17 个搜索引擎)
- ✅ 添加中文搜索 URL 编码指导

### v1.0.0 (Initial Release)
- ✅ 初始版本，双语支持
- ✅ 6 步工作流
- ✅ 4 个参考文档

## 作者

Created for OpenClaw ecosystem.

## 贡献

欢迎提交 Issue 和 Pull Request！
