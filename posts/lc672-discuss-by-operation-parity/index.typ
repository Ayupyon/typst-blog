#import "/template.typ": calver, diagram, edge, node, post

#show: post.with(
  slug: "lc672-discuss-by-operation-parity",
  title: "Problem 672题解——分类讨论操作次数奇偶性",
  course: "LeetCode",
  create: calver(2026, 12, 25),
  description: "LeetCode Problem 672 灯泡开关2——分类讨论操作次数奇偶性",
  tags: ("algorithm", "LeetCode"),
  draft: true,
)

// Write the post body below.

= 原题链接

#link("https://leetcode.cn/problems/bulb-switcher-ii/description/")[LeetCode 672
  灯泡开关2]

= 思路

== 观察

首先是对题设条件的几个观察：

+ 任意一个开关，只需要考虑操作次数的奇偶性（操作偶数次等于没有操作，操作奇数次等于操作一次）。
+ 按一次开关1，等于同时按一次开关2和开关3。

所以只需要考虑开关2，3和4，三个开关的操作次数的奇偶性，至多有8种情况。

== 分情况讨论修正开关3和4的可区分性

开关3切换所有奇数编号灯的状态：1，3，5，$dots$

开关4切换所有$3 k + 1 (k >= 0)$编号灯的状态：1，4，7，$dots$

从而，当$n <= 2$的时候，开关3和开关4的效果不能区分，所以需要额外讨论$n <= 2$的情况。

== 分类讨论

+ $"press" = 0$时，不能操作，所以答案为1。

+ $n = 1$时，$"press" >= 1$即可操作到所有灯泡可能的开关情况，共2种。

+ $n = 2$时，只需要考虑开关2和开关3，使用位掩码看开关2和开关3的奇偶性。

  #diagram(
    node((0, 0), $00$, name: <2-0>),
    node((1, -0.5), [$11$(button 1)], name: <2-3>),
    node((1, 0), [$01$(button 2)], name: <2-1>),
    node((1, 0.5), [$10$(button 3)], name: <2-2>),
    edge(<2-0>, <2-3>, "->"),
    edge(<2-0>, <2-1>, "->"),
    edge(<2-0>, <2-2>, "->"),
    alt: "两个开关的状态变化",
  )

  $"press" = 1$时只能访问3种情况，$"press" > 1$时四种情况都能访问了。

+ $n = 3$时，考虑开关2，3，4的状态变化，也使用位掩码看奇偶性。

  - $"press" = 1$时：

    #diagram(
      node((0, 0), $000$, name: <3-0>),
      node((1, -1.5), [$011$(button 1)], name: <3-3>),
      node((1, -0.5), [$001$(button 2)], name: <3-1>),
      node((1, 0.5), [$010$(button 3)], name: <3-2>),
      node((1, 1.5), [$100$(button 4)], name: <3-4>),
      edge(<3-0>, <3-3>, "->"),
      edge(<3-0>, <3-1>, "->"),
      edge(<3-0>, <3-2>, "->"),
      edge(<3-0>, <3-4>, "->"),
      alt: "一次按键三个开关的状态变化",
    )

    共有4种情况。

- $"press" = 2$时，从$"press" = 1$的四种结果进行讨论：

  #diagram(
    node((0, 0), $011$, name: <3-1-3>),
    node((1, -1.5), [$000$(button 1)], name: <3-1-0>),
    node((1, -0.5), [$010$(button 2)], name: <3-1-2>),
    node((1, 0.5), [$001$(button 3)], name: <3-1-1>),
    node((1, 1.5), [$111$(button 4)], name: <3-1-7>),
    edge(<3-1-3>, <3-1-0>, "->"),
    edge(<3-1-3>, <3-1-2>, "->"),
    edge(<3-1-3>, <3-1-1>, "->"),
    edge(<3-1-3>, <3-1-7>, "->"),

    node((1.5, 0), $001$, name: <3-2-1>),
    node((2.5, -1.5), [$010$(button 1)], name: <3-2-2>),
    node((2.5, -0.5), [$000$(button 2)], name: <3-2-0>),
    node((2.5, 0.5), [$011$(button 3)], name: <3-2-3>),
    node((2.5, 1.5), [$101$(button 4)], name: <3-2-5>),
    edge(<3-2-1>, <3-2-2>, "->"),
    edge(<3-2-1>, <3-2-0>, "->"),
    edge(<3-2-1>, <3-2-3>, "->"),
    edge(<3-2-1>, <3-2-5>, "->"),

    node((3, 0), $010$, name: <3-3-2>),
    node((4, -1.5), [$001$(button 1)], name: <3-3-1>),
    node((4, -0.5), [$011$(button 2)], name: <3-3-3>),
    node((4, 0.5), [$000$(button 3)], name: <3-3-0>),
    node((4, 1.5), [$110$(button 4)], name: <3-3-6>),
    edge(<3-3-2>, <3-3-1>, "->"),
    edge(<3-3-2>, <3-3-3>, "->"),
    edge(<3-3-2>, <3-3-0>, "->"),
    edge(<3-3-2>, <3-3-6>, "->"),

    node((4.5, 0), $100$, name: <3-4-4>),
    node((5.5, -1.5), [$111$(button 1)], name: <3-4-7>),
    node((5.5, -0.5), [$101$(button 2)], name: <3-4-6>),
    node((5.5, 0.5), [$110$(button 3)], name: <3-4-5>),
    node((5.5, 1.5), [$000$(button 4)], name: <3-4-0>),
    edge(<3-4-4>, <3-4-7>, "->"),
    edge(<3-4-4>, <3-4-6>, "->"),
    edge(<3-4-4>, <3-4-5>, "->"),
    edge(<3-4-4>, <3-4-0>, "->"),

    alt: "两次按键三个开关的状态变化",
  )

  从而，$"press" = 2$时，只有$100$这个状态不能访问到，共有7种情况。

- $"press" >= 3$时，根据上面两个转移图，可以知道8个状态都可以访问到了。

= 示例代码

```rust
impl Solution {
    pub fn flip_lights(n: i32, presses: i32) -> i32 {
        assert!(n > 0 && presses >= 0);
        if presses == 0 {
            1
        } else if n == 1 {
            2
        } else if n == 2 {
            4 - (presses == 1) as i32
        } else if presses == 1 {
            4
        } else if presses == 2 {
            7
        } else {
            8
        }
    }
}
```
