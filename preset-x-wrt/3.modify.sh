#!/usr/bin/env bash
# WR30U X-Wrt 定制初始化：dnsmasq-full + Argon 默认主题
# 放到 fork 仓库 preset-x-wrt/3.modify.sh

sed -i 's/dnsmasq-full/dnsmasq/g; s/dnsmasq/dnsmasq-full/g' include/target.mk

mkdir -p files/etc/uci-defaults
cp $(dirname $0)/uci-scripts/* files/etc/uci-defaults/

cat > files/etc/uci-defaults/99-argon-default <<'EOF'
#!/bin/sh
uci set luci.themes.Argon=/luci-static/argon
uci set luci.main.mediaurlbase=/luci-static/argon
uci commit luci
exit 0
EOF
chmod +x files/etc/uci-defaults/99-argon-default
