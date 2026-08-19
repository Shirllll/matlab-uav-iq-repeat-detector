# MATLAB UAV Repeated I/Q Signal Detector

这是无人机重复 I/Q 信号检测项目的脱敏公开版本，对应最终候选 **Experiment 82** 和独立盲测 **Experiment 83**。

公开仓库包含最终推理代码、运行所需的四个冻结模型、脱敏后的汇总指标，以及一个简化调用入口。原始 I/Q、训练数据、blind 标签、逐流推理检查点和本机路径均未公开。

## 方法概览

最终检测流程由四部分组成：

1. 对长 I/Q 流构造固定预算的因果候选边，避免保存完整的两两相似度矩阵。
2. 使用步长近似完成快速匹配，并仅对有希望的候选执行完整精确匹配。
3. 使用由 train-only teacher 压缩得到的单棵决策树，在固定阈值快速分支和多阈值区间控制分支之间路由。
4. 在困难分支加入召回安全补偿：仅补入未被覆盖、置信度不低于 0.15、并且至少有 3 个窗口支持的检测。

## 最终盲测结果

Experiment 83 使用 108 条全新流、覆盖 9 个挑战套件，并在候选冻结后生成。推理结果先封存，随后才解封标签评分。

| 指标 | 结果 |
|---|---:|
| Macro F1 | 0.8180 |
| Original-domain F1 | 0.9522 |
| External-domain F1 | 0.8126 |
| External-domain recall | 0.8331 |
| Combined-hard F1 | 0.7310 |
| Boundary recall | 0.8174 |
| False positives / million samples | 6.6845 |
| Worst runtime ratio | 1.9679x |

全部预注册门槛均通过。完整汇总见 [`results/`](results/)。

## 环境

- MATLAB R2024b（最终验证版本）
- Statistics and Machine Learning Toolbox
- Deep Learning Toolbox

## 快速使用

```matlab
raw_iq = your_complex_iq_vector(:);
result = detect_repeated_iq(raw_iq, "capture_001");

% 每行：[start_index, end_index, confidence, window_count]
detections = result.detections
```

`raw_iq` 必须是一维复数或实数数值向量，且至少包含 512 个采样点。索引采用 MATLAB 的 1-based 约定。

## 目录

- `detect_repeated_iq.m`：公开推理入口。
- `src/`：最终部署路径的函数依赖。
- `models/`：四个冻结模型文件。
- `results/`：脱敏后的 tune、blind、runtime 和 smoke-test 汇总。
- `experiment*_config.m`：为冻结依赖链保留的配置。

## 数据与复现边界

本仓库可以对用户提供的 I/Q 向量执行冻结模型推理，但不包含内部生成器数据、原始流或 blind 标签。因此，它支持部署路径复现，不支持从零重建全部训练集或重新训练相同模型。

## 公开范围与许可

这是研究成果的公开审阅版本。仓库当前未附带开源许可证；除 GitHub 浏览和审阅所必需的权限外，不自动授予再分发或商业使用许可。

