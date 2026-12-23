FROM jpillora/chisel:latest
# Chisel server: nhan ket noi tu app tren dien thoai, mo cong 25565 cho nguoi choi
CMD ["sh", "-c", "chisel server --port ${PORT:-8080} --reverse --auth ${CHISEL_AUTH:-sothu:doimatkhaunay} --key ${CHISEL_KEY:-sothusmp}"]
