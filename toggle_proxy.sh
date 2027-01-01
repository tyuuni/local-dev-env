if test -n "$http_proxy"
  set -e http_proxy https_proxy HTTP_PROXY HTTPS_PROXY
  echo "proxy off"
else
  set -gx http_proxy http://127.0.0.1:7891
  set -gx https_proxy http://127.0.0.1:7891
  set -gx NO_PROXY localhost,127.0.0.1
  set -gx HTTP_PROXY http://127.0.0.1:7891
  set -gx HTTPS_PROXY http://127.0.0.1:7891
  echo "proxy on (127.0.0.1:7891)"
end
