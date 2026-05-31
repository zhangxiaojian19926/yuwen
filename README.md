# 诗词画境

AI 古诗词图文转化软件 — 面向 6-9 岁儿童家长

## 技术栈

- **Flutter 3.16** / Dart 3
- **flutter_bloc** 状态管理（Clean Architecture）
- **Dio** 网络层
- **GetIt** 依赖注入
- **TDD** 开发模式（每功能必测）

## TDD 开发规范

```
Red → Green → Refactor

1. 写一个失败的测试（Red）
2. 写最少量代码让测试通过（Green）
3. 重构代码（Refactor）
4. CI 必须全部测试通过才能合并
```

## 目录结构

```
lib/
├── core/           # 通用常量、错误、网络、工具
├── features/       # 功能模块（每个模块独立）
│   ├── auth/       # 用户认证
│   │   ├── data/  # 数据层（models, datasources, repositories）
│   │   ├── domain/ # 领域层（entities, repositories, usecases）
│   │   └── presentation/ # 表现层（bloc, pages, widgets）
│   ├── poems/      # 诗词库
│   ├── ai_tasks/   # AI 生成任务
│   └── vip/        # VIP 订阅
└── shared/         # 共享组件

test/
├── features/       # 功能测试
│   └── <feature>/  # 每个功能的测试
└── mocks/          # Mock 数据
```

## 模块开发顺序

| 顺序 | 模块 | 依赖 |
|------|------|------|
| 1 | auth | 无 |
| 2 | poems | auth |
| 3 | ai_tasks | auth, poems |
| 4 | vip | auth, poems |

## 运行

```bash
flutter pub get
flutter test                    # 运行所有测试
flutter test test/features/auth/ # 运行单个模块测试
flutter analyze                 # 代码分析
flutter run                    # 运行 App
```

## CI/CD

- GitHub Actions 自动运行 TDD 测试
- 覆盖率门槛：≥ 70%
- 每次 PR 必须通过全部测试
