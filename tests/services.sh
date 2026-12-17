#!/usr/bin/env bash
set -euo pipefail
source "${BASH_SOURCE[0]%/*}/../lib/walker.sh"
frontend_request() {
    case $1 in
        service-list) echo '[{"unit":"sample.service","mode":"direct","active":true,"region":"host","bridges":["testbr"],"waiting":false}]' ;;
        locations) echo '[{"id":"regionA","name":"A","country":"US"}]' ;;
        service-set) echo "$*" ;;
        *) return 1 ;;
    esac
}
choose() {
    case $1 in
        'System services'*) [[ $2 == 'sample.service · Excluded · testbr and guests' ]] || exit 3; echo 0 ;;
        *'Network route') [[ $4 == *Current ]] || exit 3; echo "$choice" ;;
        *'host VPN matches') [[ $2 == 'Any host VPN location'* && $3 == 'A · US' ]] || exit 3; echo 1 ;;
        *) exit 3 ;;
    esac
}
perform() { frontend_request "$@"; }
choice=1
[[ $(service_menu) == 'service-set sample.service vpn regionA' ]]
choice=0
[[ $(service_menu) == 'service-set sample.service default host' ]]
choice=2
[[ -z $(service_menu) ]]
echo 'Service picker, location pin, restore and no-op passed.'
