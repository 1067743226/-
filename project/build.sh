#!/bin/sh
if [ "$1" = "build" ];then
    mkdir /home/changsheng/project/project65416/project
    cp -a /home/changsheng/project/project65416/server/. /home/changsheng/project/project65416/project/
    cd /home/changsheng/project/project65416/project
    rm -rf /home/changsheng/project/project65416/server
    echo "执行成功"
fi
