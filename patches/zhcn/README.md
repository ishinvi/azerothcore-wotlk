# 模块对话菜单 zhCN 汉化补丁

本目录存放对 `modules/` 下三个模块的对话菜单中文本地化改动，以 patch 形式纳入主仓库版本控制。
因为主仓库 `.gitignore` 忽略了 `modules/`，这些改动无法随模块源码一起被跟踪；若按 `modules.lock`
重新克隆模块，需重新 apply 这些补丁，否则对话菜单会回退为英文。

NPC 名称/称号的汉化属于数据层，见
`data/sql/updates/pending_db_world/rev_1785426104000000000.sql`（提交 `41cb0274a`），
由 worldserver 的 SQL 更新器自动应用，无需在此处理。

## 适用版本

补丁基于 `modules.lock` 中记录的模块 commit：

| 模块 | 上游 commit |
| --- | --- |
| mod-item-upgrade   | `e00d639e7e793c68011b92ac839a49ef28bdbc46` |
| mod-mythic-plus    | `e2a487d358c1c1c562d686f53a3e269b2cf1b8c5` |
| mod-instance-reset | `1e2c20770f40f5382348b7649291371f47c86812` |

mod-transmog 的汉化沿用模块自带的 `zhCN` 语言表，无需补丁。

## 应用方式

在主仓库根目录执行（克隆好模块之后、CMake 配置之前）：

```bash
git -C modules/mod-item-upgrade   apply ../../patches/zhcn/mod-item-upgrade-zhcn.patch
git -C modules/mod-mythic-plus    apply ../../patches/zhcn/mod-mythic-plus-zhcn.patch
git -C modules/mod-instance-reset apply ../../patches/zhcn/mod-instance-reset-zhcn.patch
```

应用后正常 CMake + 编译即可。补丁只修改 gossip 菜单与提示文本，不改变模块功能逻辑。
