# Mac系统图片处理指南

## 1. 下载图片到本地

### 方法一：使用终端命令（推荐）

```bash
# 进入项目根目录
cd /home/z/my-project

# 创建图片目录
mkdir -p public/images/food
mkdir -p public/images/experiences

# 下载美食图片
curl -o public/images/food/hot-dry-noodles.jpg "https://z-cdn-media.chatglm.cn/files/331b9268-e562-43d4-83ee-90fb96adc314_Home%20of%20Hot%20Dry%20Noodles.jpg?auth_key=1762245866-0214907125b94281ade3559537eee297-0-1877b054f9eb91524e11b2b24f0cf08c"

# 下载体验图片
curl -o public/images/experiences/west-lake.jpg "https://z-cdn-media.chatglm.cn/files/7bf23d36-b75f-45cf-968f-56b80ff85e11_west%20lake.jpg?auth_key=1762245866-629c396822204658b4cdc27d89eb0da5-0-5cfb9553cd2b4f440830d4b004390f23"
curl -o public/images/experiences/jiuzhaigou-forest.jpg "https://z-cdn-media.chatglm.cn/files/77dde329-8907-4dd5-bd04-8cb76251a1d6_%E4%B9%9D%E5%AF%A8%E6%B2%9F.jpeg?auth_key=1762245866-ead97ecc98974e04885a78b6695eaac7-0-73a7d1b2e4440f8d4f3d54269eaf6928"
curl -o public/images/experiences/zhangjiajie.jpg "https://z-cdn-media.chatglm.cn/files/6886df3e-7c50-45cc-a3da-1638dee002a2_zhangjiajie.jpg?auth_key=1762245866-c94730e198424fe0ba157df6b6915efe-0-3a791e352fab019754eb48035f135d72"
curl -o public/images/experiences/terracotta-warriors.jpg "https://z-cdn-media.chatglm.cn/files/753830ba-c673-4905-8fe1-e6a4559ce70f_Terracotta%20Warriors%20%26%20Ancient%20City%20Wall%20Ancient%20history%20.jpg?auth_key=1762245866-5f8d498775f741dca8fbd5e8a575252f-0-fa89848fa0784d080afe03570fc79d03"
curl -o public/images/experiences/chengdu-museum.jpg "https://z-cdn-media.chatglm.cn/files/81858c1c-5110-4d00-872f-f7ca88290810_Chengdu%20Museum%20Night%20Tour.jpg?auth_key=1762245866-80194ff351b84fc9b5c3d9df279c1548-0-be762482cccdcd3cbe22fd076beba7df"
curl -o public/images/experiences/shadow-puppet.jpg "https://z-cdn-media.chatglm.cn/files/37103585-92c4-40d9-8eab-a58e82c3647b_Shadow%20Puppet%20Experience.jpg?auth_key=1762245866-7a4e339a9d5d4290ad9dc8f524d1ec7a-0-e4a37c0e056366b1b725b4edc5518a8a"
```

### 方法二：使用浏览器手动下载

1. 在浏览器中打开每个图片URL
2. 右键点击图片 → "存储图像为..."
3. 保存到对应目录：
   - 热干面图片 → `public/images/food/hot-dry-noodles.jpg`
   - 西湖图片 → `public/images/experiences/west-lake.jpg`
   - 九寨沟图片 → `public/images/experiences/jiuzhaigou-forest.jpg`
   - 张家界图片 → `public/images/experiences/zhangjiajie.jpg`
   - 兵马俑图片 → `public/images/experiences/terracotta-warriors.jpg`
   - 成都博物馆图片 → `public/images/experiences/chengdu-museum.jpg`
   - 皮影戏图片 → `public/images/experiences/shadow-puppet.jpg`

## 2. 优化图片（可选但推荐）

### 使用Mac自带的sips工具调整尺寸

```bash
# 调整图片尺寸为800px宽度（保持比例）
cd public/images/food
sips -Z 800 hot-dry-noodles.jpg --out hot-dry-noodles-optimized.jpg

cd ../experiences
sips -Z 800 west-lake.jpg --out west-lake-optimized.jpg
sips -Z 800 jiuzhaigou-forest.jpg --out jiuzhaigou-forest-optimized.jpg
sips -Z 800 zhangjiajie.jpg --out zhangjiajie-optimized.jpg
sips -Z 800 terracotta-warriors.jpg --out terracotta-warriors-optimized.jpg
sips -Z 800 chengdu-museum.jpg --out chengdu-museum-optimized.jpg
sips -Z 800 shadow-puppet.jpg --out shadow-puppet-optimized.jpg
```

### 使用ImageOptim应用优化文件大小

1. 从Mac App Store安装ImageOptim（免费）
2. 将图片文件夹拖拽到ImageOptim
3. 自动压缩图片，保持质量

### 使用在线工具

- [TinyPNG](https://tinypng.com/) - 在线压缩PNG和JPG
- [Squoosh](https://squoosh.app/) - Google的在线图片压缩工具

## 3. 验证图片是否正确下载

下载完成后，检查文件是否存在：

```bash
ls -la public/images/food/
ls -la public/images/experiences/
```

应该能看到对应的图片文件。

## 4. 更新代码使用本地图片

代码已经更新为使用本地图片路径：

- 美食图片：`/images/food/hot-dry-noodles.jpg`
- 体验图片：`/images/experiences/[图片名].jpg`

## 5. 测试网站

启动开发服务器测试图片是否正常显示：

```bash
npm run dev
```

在浏览器中访问 http://localhost:3000 查看图片是否正常加载。

## 常见问题解决

### 如果curl命令失败
- 检查网络连接
- 确保URL正确
- 尝试使用浏览器手动下载

### 如果图片无法显示
- 检查文件路径是否正确
- 确认文件名大小写匹配
- 检查文件权限

### 如果图片太大影响加载
- 使用上述优化方法压缩图片
- 考虑使用WebP格式（需要浏览器支持）