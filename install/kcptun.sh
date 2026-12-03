VER=20251017
PKG=kcptun-linux-amd64-${VER}.tar.gz
mkdir kcptun
cd kcptun
wget https://raw.githubusercontent.com/hxzmm/kcptun/master/install/${PKG}
tar xfvz ${PKG}
wget https://raw.githubusercontent.com/hxzmm/kcptun/master/install/kcptun.conf
wget -O /etc/systemd/system/kcptun.service https://raw.githubusercontent.com/hxzmm/kcptun/master/install/kcptun
chmod 644 /etc/systemd/system/kcptun.service
systemctl daemon-reload
systemctl enable kcptun
systemctl restart kcptun
systemctl status kcptun
