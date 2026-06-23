# 项目总览

项目：{{PROJECT_NAME}}
创建时间：{{CREATED_AT}}

## 使用目标

这个项目用于把一个真实样品问题整理成可讨论的技术方案：

1. 样品与缺陷分析
2. 打光方案推荐
3. FOV、镜头、像素精度估算
4. 机械布局建议
5. 测试验证计划
6. 风险复盘
7. 技术方案输出

## 推荐使用顺序

1. 打开 `INPUT_FORM.html`，先用中文表单整理信息。
2. 把表单生成的内容复制到对应 Markdown 文件。
3. 打开 FOV 计算器，把结果复制到 `03_fov_lens_result.md`。
4. 打开 Ray Optics / SolveSpace / FreeCAD 做验证。
5. 运行 `generate_proposal.bat` 生成方案。

## 重要原则

先判断“能不能稳定看见”，再讨论算法和性能承诺。
