#!/usr/bin/env bash
# WR30U X-Wrt 定制：拉 X-Wrt 源码 + Nikki feed + Argon 主题
# 放到 fork 仓库 preset-x-wrt/3.clone.sh

CODE_DIR=_firmware_code
SWITCH_LATEST_TAG=false
git clone https://github.com/x-wrt/x-wrt.git $CODE_DIR
mv ./$CODE_DIR/* ./
mv ./$CODE_DIR/.git ./
rmdir ./$CODE_DIR

# Nikki 官方编译集成方式：加 feed（包：nikki / luci-app-nikki / mihomo-meta）
echo "src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main" >> feeds.conf.default

# Argon 主题走 supply 本地包目录
SUPPLY_DIR=_supply_packages
echo "src-link supply $PWD/$SUPPLY_DIR" >> feeds.conf.default
mkdir $SUPPLY_DIR && cd $SUPPLY_DIR
git clone --depth 1 https://github.com/jerrykuku/luci-theme-argon.git
git clone --depth 1 https://github.com/jerrykuku/luci-app-argon-config.git
