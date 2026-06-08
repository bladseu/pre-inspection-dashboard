# 预质检补差看板

这是一个单文件网页看板，入口是 `index.html`。不需要 Node.js 或数据库，Mac 自带 Python 即可启动。

## 在 Mac mini 上运行

```bash
git clone <你的 GitHub 仓库地址>
cd <仓库目录>
chmod +x start.command
./start.command
```

然后在 Mac mini 浏览器打开：

```text
http://localhost:8088
```

如果要让局域网其他电脑访问，先查看 Mac mini 的局域网 IP：

```bash
ipconfig getifaddr en0
```

然后在其他电脑打开：

```text
http://<Mac mini 的局域网 IP>:8088
```

## 数据导入

页面支持 CSV 导入。建议表头：

```text
date,inspection_type,channel,submit_product_category_name,diff_value_names,diff_value_group,diff_name_names,inspection_cnt,compensation_trigger_cnt,compensation_accept_cnt,compensation_num,compensation_status_name
```

`compensation_status_name` 支持 `补差成功`、`取消补差`，页面默认筛选 `补差成功`。

## 推送到 GitHub

第一次创建仓库后，在本目录执行：

```bash
git init
git add .
git commit -m "Add pre-inspection dashboard"
git branch -M main
git remote add origin <你的 GitHub 仓库地址>
git push -u origin main
```

