# 参与 QDL Slide Workshop

先开 Issue 说明问题、期望结果和验收方式，认领后再开发。改动同一份 Skill 前，在 Issue 中协调编辑范围。

## 首次加入

接受协作邀请后，克隆仓库。把下面的 your-name 换成团队分配给你的个人分支标识。已有远端个人分支时，使用 `git switch --track origin/dev/your-name`，跳过创建和首次推送。

```bash
git clone https://github.com/VinsonLab/QDL-Slide-Workshop.git
cd QDL-Slide-Workshop
git switch -c dev/your-name origin/develop --no-track
git push -u origin dev/your-name
```

个人分支长期保留。只向自己的分支推送，分支名本身不提供权限隔离。外部贡献者可从自己的 Fork 提交 PR 到 develop。

## 日常开发

在个人分支上执行以下命令。先确认工作区干净，再同步集成分支。

```bash
git status -sb
git fetch origin
git merge origin/develop
pwsh -File scripts/validate.ps1
```

修改后再运行一次检查。用 `git add <文件路径>` 按文件暂存，检查 `git diff --cached` 后提交并推送。提交标题使用 `类型: 中文摘要`，例如 `fix: 恢复进度时保留已确认页面`。可用类型包括 feat、fix、docs、refactor、test、chore、ci。

## 评审与合并

1. 个人分支向 develop 提交 PR，关联 Issue，提供验证步骤。一个个人分支同一时间只维护一个待合并任务。
2. develop 需要 1 名有写权限的队友批准。发布时由维护者从 develop 向 main 提交 PR，需要 2 名队友批准。作者不能自批。新改动推送后重新评审。
3. 两个分支都要求 QDL validation 通过、讨论已解决。使用 Create a merge commit，合并后保留源分支。冲突在个人分支解决，禁止强推。
4. 紧急修复可从 main 创建 hotfix/简述，按 main 的审核要求合并，再通过 PR 将 main 同步回 develop。常规发布后也通过 PR 同步发布分支产生的独有变更。

## 发布

在 develop 上通过 PR 准备发布，核对插件清单版本、CHANGELOG 和实际行为。修复递增补丁号，兼容功能递增次版本，不兼容更改递增主版本。发布 PR 合并后，在对应 main 提交创建 vX.Y.Z 标签和 GitHub Release，列出变化、迁移要求和已知限制。

## 验证范围

本地检查需要 PowerShell 7。脚本校验清单、技能元数据和 README 相对链接。修改学习流程时，手动演练一次“先追问、再确认、生成一页、恢复进度”，在 PR 记录实际观察结果。
