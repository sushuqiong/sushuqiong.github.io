library(DiagrammeR)
grViz("
digraph flowchart {
  graph [layout = dot, rankdir = TB]
  node [shape = box, style = rounded]
  A [label = '队列纳入']
  B [label = '差异分析']
  C [label = '机器学习筛选']
  D [label = '验证']
  A -> B -> C -> D
}")
