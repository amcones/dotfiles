proxy() {
  export http_proxy=http://127.0.0.1:6152
  export https_proxy=http://127.0.0.1:6152
  export all_proxy=socks5://127.0.0.1:6153
}

unproxy() {
  unset http_proxy
  unset https_proxy
  unset all_proxy
}

showproxy() {
  env | grep -i proxy
}
