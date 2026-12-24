#import "/template.typ": calver, post

#show: post.with(
  slug: "agy-remote-control-network-issue",
  title: "antigravity cli远程控制代理配置",
  course: "Misc",
  create: calver(2026, 12, 24),
  description: "antigravity cli headless远程控制在linux下使用systemd的网络代理配置",
  tags: ("misc", "antigravity"),
  draft: false,
)

// Write the post body below.

= 起因

antigravity
cli支持开启远程控制的headless守护进程，用来建立一个在网页端antigravity也能操控远程主机会话的tunnel。

这个守护进程在linux下的实现方式是创建了一个用户级的systemd服务`antigravity-cli-daemon.service`。

如果在linux主机下没有配置透明代理，那么这个服务不会自动读取在交互会话配置中设置的代理配置，从而会产生认证超时的情况，此时使用journalctl查看日志会看到形如下面的内容：

```
Warning: could not determine authenticated account: failed to get load code assist response: context deadline exceeded
```

这个情况感觉和docker的daemon没有配置好代理的现象是类似的。

= 解决

修改daemon服务的覆写配置：

```
systemctl --user edit antigravity-cli-daemon.service
```

在打开的编辑器界面中输入需要的代理配置：

```
[Service]
Environment="http_proxy=<your-proxy-url>"
Environment="https_proxy=<your-proxy-url>"
Environment="HTTP_PROXY=<your-proxy-url>"
Environment="HTTPS_PROXY=<your-proxy-url>"
```

重启服务（使用systemctl或者antigravity cli提供的命令均可），即可正常使用。
