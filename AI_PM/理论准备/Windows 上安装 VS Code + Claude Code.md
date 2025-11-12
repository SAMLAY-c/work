
### 一、安装 VS Code（3 分钟搞定）
1. 打开浏览器访问官方下载页  
   https://code.visualstudio.com/  
   页面中央绿色大按钮 “Download for Windows” 直接点 → 下载完得到一个 `VSCodeUserSetup-x64-*.exe`。  
2. 双击 exe → 一路 “下一步” 即可（**注意第 3 步勾选 “添加到 PATH”**，默认就是打勾的，别取消）。  
3. 装完在开始菜单找到 “Visual Studio Code” 打开，界面是中文即成功。  

> 第一次打开会提示装一些常用插件，点 “安装” 就行，全部默认即可。  

---

### 二、安装 Claude Code（原生 Windows 版，不用 Linux 虚拟机）
#### ① 先装两个 “运行环境”
1. **Node.js 18 或以上**  
   打开官网 https://nodejs.org/ → 左边 LTS 大按钮下载 → 双击安装 → 一路 “Next” 到底。  
   装完按 `Win + R` 输入 `cmd` 回车，在黑框里输入：  
   ```
   node -v
   ```
   只要出现 `v18.x.x` 即 OK。  
2. **Git for Windows**  
   打开 https://git-scm.com/download/win → 下载完双击安装 → 全部默认 “Next” 到底。  

#### ② 一键装 Claude Code
1. 仍在刚才的黑框（cmd）里复制下面命令，回车：  
   ```
   npm install -g @anthropic-ai/claude-code
   ```
   等待进度条跑完，出现几行 `added xxx packages` 即可。  
2. 验证：继续输入：  
   ```
   claude --version
   ```
   只要出现 `2.x.x` 字样即安装成功 。  

---

### 三、拿到 “钥匙” 并告诉 Claude Code
#### ① 免费申请 API 令牌（推荐中转站，不用国外信用卡）
1. 浏览器打开 https://code.zxin.de/console/token  
   注册 → 登录 → 左侧 “API 令牌” → “添加令牌”：  
   - 令牌分组务必选 **“Claude Code 专用”**  
   - 额度选 “无限”  
   - 提交后点 “复制” 得到一串 `sk-xxx…` 先粘到记事本。  
【找林】：
正确的密钥是：**cac08bae6ee84d06a21b58c6c9781af5.dBAUioDBjiRs0ajg**
#### ② 把钥匙写进系统（一次设置永久生效）
1. `Win + S` 搜索 “环境变量” → 点 “编辑系统环境变量”。  
2. 在弹出窗口右下角点 “环境变量(N)…” → 上半部分 “用户变量” 点 “新建(N)…”：  
   - 变量名：`ANTHROPIC_AUTH_TOKEN`  
   - 变量值：刚才复制的 `sk-xxx…`  
   再点 “新建” 一次：  
   - 变量名：`ANTHROPIC_BASE_URL`  
   - 变量值：`https://code.zxin.de`  
3. 全部 “确定” 关掉窗口，**重启一次电脑**（让变量生效）。  

---

### 四、第一次运行（全程中文对话）
1. 在桌面空白处 `Shift + 鼠标右键` → “在此处打开终端窗口” → 输入：  
   ```
   claude
   ```
2. 第一次会提示 “Do you want to use this API key?” → 键盘输入 `y` 回车。  
3. 出现 `✓ Connected` 后，底部输入框即可直接敲中文：  
   ```
   # 帮我写一个 hello world 的网页
   ```
   回车，它就会自动在当前文件夹生成文件。  

---

### 五、在 VS Code 里直接用
![[Pasted image 20251110210949.png]]
1. VS Code 左侧插件图标 → 搜索 “Claude Code for vscode ” → 安装官方扩展。  
2. 安装完重启 VS Code，打开任意文件夹，右上角会出现一个 “Claude” 小图标，点击即可侧边栏呼出 Claude Code，对话、改代码、一键应用 diff 全图形化 。  

---

### 六、常见小白问题速查
| 现象 | 90% 的解决办法 |
|---|---|
| 输入 `claude` 提示 “不是内部或外部命令” | 没重启电脑 / 安装时 PATH 没勾，重新安装 Node.js 并重启。 |
| 报错 `403` 或 `401` | API 令牌分组选错，重新申请时务必选 “Claude Code 专用”。 |
| 只想中文回答 | 在对话框输入 `# 以后请始终用中文回复我` 并回车，选 “User memory” 即可永久记住 。 |

---

照着做完，你就拥有：  
- 能写代码、能跑脚本的 VS Code；  
- 能在终端或 VS Code 里直接聊天的 Claude Code；  
- 全程中文提示，零命令行基础也能玩。  

祝使用愉快，遇到问题随时把报错复制给 AI，它会继续带你下一步！