#!/bin/bash

# 图片下载脚本
# 在Mac系统上下载所有需要的图片到本地

echo "开始下载图片..."

# 创建目录
mkdir -p public/images/destinations
mkdir -p public/images/experiences
mkdir -p public/images/food
mkdir -p public/images/hero

# 下载美食图片
echo "下载美食图片..."
cd public/images/food
curl -o "hot-dry-noodles.jpg" "https://z-cdn-media.chatglm.cn/files/331b9268-e562-43d4-83ee-90fb96adc314_Home%20of%20Hot%20Dry%20Noodles.jpg?auth_key=1762245866-0214907125b94281ade3559537eee297-0-1877b054f9eb91524e11b2b24f0cf08c"

# 下载体验图片
echo "下载体验图片..."
cd ../experiences
curl -o "west-lake.jpg" "https://z-cdn-media.chatglm.cn/files/7bf23d36-b75f-45cf-968f-56b80ff85e11_west%20lake.jpg?auth_key=1762245866-629c396822204658b4cdc27d89eb0da5-0-5cfb9553cd2b4f440830d4b004390f23"
curl -o "jiuzhaigou-forest.jpg" "https://z-cdn-media.chatglm.cn/files/77dde329-8907-4dd5-bd04-8cb76251a1d6_%E4%B9%9D%E5%AF%A8%E6%B2%9F.jpeg?auth_key=1762245866-ead97ecc98974e04885a78b6695eaac7-0-73a7d1b2e4440f8d4f3d54269eaf6928"
curl -o "zhangjiajie.jpg" "https://z-cdn-media.chatglm.cn/files/6886df3e-7c50-45cc-a3da-1638dee002a2_zhangjiajie.jpg?auth_key=1762245866-c94730e198424fe0ba157df6b6915efe-0-3a791e352fab019754eb48035f135d72"
curl -o "terracotta-warriors.jpg" "https://z-cdn-media.chatglm.cn/files/753830ba-c673-4905-8fe1-e6a4559ce70f_Terracotta%20Warriors%20%26%20Ancient%20City%20Wall%20Ancient%20history%20.jpg?auth_key=1762245866-5f8d498775f741dca8fbd5e8a575252f-0-fa89848fa0784d080afe03570fc79d03"
curl -o "chengdu-museum.jpg" "https://z-cdn-media.chatglm.cn/files/81858c1c-5110-4d00-872f-f7ca88290810_Chengdu%20Museum%20Night%20Tour.jpg?auth_key=1762245866-80194ff351b84fc9b5c3d9df279c1548-0-be762482cccdcd3cbe22fd076beba7df"
curl -o "shadow-puppet.jpg" "https://z-cdn-media.chatglm.cn/files/37103585-92c4-40d9-8eab-a58e82c3647b_Shadow%20Puppet%20Experience.jpg?auth_key=1762245866-7a4e339a9d5d4290ad9dc8f524d1ec7a-0-e4a37c0e056366b1b725b4edc5518a8a"

# 返回项目根目录
cd ../../..

echo "图片下载完成！"
echo "目录结构："
echo "├── public/images/"
echo "│   ├── food/"
echo "│   │   └── hot-dry-noodles.jpg"
echo "│   └── experiences/"
echo "│       ├── west-lake.jpg"
echo "│       ├── jiuzhaigou-forest.jpg"
echo "│       ├── zhangjiajie.jpg"
echo "│       ├── terracotta-warriors.jpg"
echo "│       ├── chengdu-museum.jpg"
echo "│       └── shadow-puppet.jpg"