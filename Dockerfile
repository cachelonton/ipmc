FROM alpine:3.20
RUN apk add --no-cache ca-certificates wget \
 && wget -qO /tmp/chisel.gz https://github.com/jpillora/chisel/releases/download/v1.10.1/chisel_1.10.1_linux_amd64.gz \
 && gzip -d /tmp/chisel.gz \
 && mv /tmp/chisel /usr/local/bin/chisel \
 && chmod +x /usr/local/bin/chisel
# Tram duong ham: nhan ket noi tu app, mo cong 25565 cho nguoi choi
CMD ["sh", "-c", "exec chisel server --port ${PORT:-8080} --reverse --auth ${CHISEL_AUTH:-sothu:doimatkhaunay} --key ${CHISEL_KEY:-sothusmp}"]
