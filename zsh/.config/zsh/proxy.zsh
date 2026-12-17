proxy() {
  export http_proxy=http://127.0.0.1:6152
  export https_proxy=http://127.0.0.1:6152
  export all_proxy=socks5://127.0.0.1:6153
  export no_proxy="localhost,127.0.0.1,::1,Atlas.local,.local,192.168.0.0/16"
  export NO_PROXY="$no_proxy"
}

unproxy() {
  unset http_proxy
  unset https_proxy
  unset all_proxy
  unset no_proxy
  unset NO_PROXY
}

showproxy() {
  env | grep -i proxy
}
