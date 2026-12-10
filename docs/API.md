# ZLT X28 / X28 PRO Router API Documentation

Every web-panel command of the router is called through a single endpoint:

```text
POST http://<host>/cgi-bin/http.cgi
```

The request body is JSON and the command is selected by the `cmd` field (integer). Every response shares the envelope fields `success`, `cmd` and `message`; the actual payload (when present) is in the remaining keys, usually under `datas`.

## General Rules

- **Method:** the `method` value inside the body (`GET`/`POST`) selects read vs. write; the Method column below shows exactly that value.
- **Authentication:** `BaseHttpClient` injects `sessionId` and `language` into every body automatically, plus the current token when the method is POST. API functions only receive their command-specific parameters.
- **Errors:** if the router responds with `success: false` or a `NO_AUTH`/`LOGIN_TIMEOUT` message, the HTTP layer converts it to an `HttpFailure`; auth failures additionally notify the `SessionGuard`, which triggers session renewal or a redirect to the login screen — except inside `AuthApi` (the login flow itself), where expiry notification is suppressed (`notifySessionExpired: false`) so a failed login attempt never bounces the user mid-login.
- **Models:** every read API returns a dedicated payload-only model (in `lib/models/`, only that API's own data fields — no envelope properties) parsed in `lib/parse_json/<feature>_parse_json.dart` (shared base `ParseJson` in `parse_json.dart`) (all parser methods take the raw response (`dynamic data`), decode and parse it themselves, and are nullable with try/catch + debug log on failure). The success check runs in the API layer: `modelResponse` (reads) and `commandFailure` (setters) verify the envelope `success` flag after parsing and, on failure, return an `HttpError` whose message comes from the parsed `CommandResult`. Setter/command APIs return `HttpError?` — `null` means success. `CommandResult` itself remains only as the shared envelope for success/message checks and for inherently dynamic payloads (system log text, file data, custom-command and network-tool output, PLMN/operator scan dialogs).

## Login Flow

1. `cmd 232` (`getNextLoginTime`) → obtain the `token`.
2. Hash the password as `sha256(token + password)`.
3. `cmd 100` (`login`) with `username`, hashed `passwd`, `token` and `subcmd` → obtain `sessionId`.
4. After every POST, renew the token with `cmd 233` (`resetLoginTime`).

## Firmware Notes (live-observed on X28 PRO, firmware 8.5.4.3)

- `cmd 206` (WAN_INFO) always fails with "Parameters of the CMD can't identify"; WAN info is read from `cmd 133` instead.
- `cmd 234` (Telnet) and `cmd 409` (SSH) return `LIMITED_ACCESS` for both GET and POST on the `user` build with a level-1 account, even though the panel shows the tabs.
- The token is critical for `cmd 233`: calling it without a valid token can invalidate the session.
- `cmd 82` (LTE status) is slow and flaky and may time out.
- `cmd 207` (device info) sometimes returns `NO_AUTH` on this firmware/session.
- `cmd 209`/`210` (Wi-Fi status) return empty `wifi_ssid`, `wifi_enable` and `wifi_wpa` fields; the SSID is filled in `WifiApi` from the base64 SSID in the wireless configuration instead.
- The router accepts a single session and its embedded HTTP server handles concurrency poorly; live tests must run sequentially (`--concurrency=1`).

## AuthApi

Authentication and login-session management.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 232 | GET | `getNextLoginTime` | `NextLogin?` | Read login token and wait time until the next login attempt — Token fetched before login; the password is hashed as sha256(token + password). |
| 233 | GET | `resetLoginTime` | `ResetLoginTime?` | session token renewal/reset — Renews the token after every POST (cmd 233). Calling it without a valid token can kill the session, so the current token must be set on the client first. |
| 100 | POST | `login` | `LoginResult?` | log in to the panel and obtain a session — Uses cmd 100; the body carries username, hashed passwd, token and subcmd, and returns a sessionId. |
| 101 | POST | `logout` | `HttpError?` | log out of the panel — Closes the current session on the router. |

## DeviceApi

General device information and system status (read-only).

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 113 | GET | `getSysStatus` | `SysStatus?` | Read overall system status and uptime — also exposes `current_card_type` and `wlan2g_switch`/`wlan5g_switch` (+ `_0`) and `wifiDown` for the Overview signal/SIM/Wi-Fi rows. |
| 0 | GET | `getSysInfo` | `SysInfo?` | Read system information (cmd 0) |
| 207 | GET | `getDeviceInfo` | `DeviceInfo?` | Read device information (incl. device temperature) — Cmd 207; on this firmware/session it sometimes returns NO_AUTH (live observation). |
| 43 | GET | `getDeviceVersionInfo` | `DeviceVersionInfo?` | Read firmware/hardware/board version |
| 401 | GET | `getDashboardInfo` | `DashboardInfo?` | Read panel dashboard totals/speeds (sent/received data, sent/receive speed, connections, RSRP) — parser accepts common alias keys and skips empty/`NULL` values. |

## NetworkApi

Network and internet: WAN/LAN, mobile network, DHCP, routes and traffic.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 133 | GET | `getWanInfo` | `WanInfo?` | Read WAN information — Reads from cmd 133 (ROUTER_INFO); cmd 206 (WAN_INFO) always fails with "Parameters of the CMD" on this firmware. Expands to mobile (`wan_*`, IPv6 set), wired (`wired_wan_*`) and WLAN (`wlan_wan_*`) groups; `"NULL"` values normalize to null. |
| 291 | GET | `getMultiWanInfo` | `MultiWanInfo?` | Read multi-WAN info entries (name/APN, IP, gateway, DNS, status) for the Overview table; unknown list keys are tolerated. |
| 497 | GET | `getMultiWiredWanInfo` | `MultiWiredWanInfo?` | Read multi-wired WAN info entries (IP, netmask, gateway, MAC, DNS1/2, status) for the Overview table. |
| 208 | GET | `getLanInfo` | `LanInfo?` | Read LAN status |
| 82 | GET | `getLteStatus` | `LteStatus?` | Read LTE/5G status and signal — Cmd 82 is slow and flaky and may time out. |
| 213 | GET | `getApnConfig` | `ApnConfig?` | Read main mobile APN configuration (typed `ApnConfig`: profile/APN/MTU/NAT name+switch/selectType/auth/PPP fields). |
| 213 | POST | `setApnConfig` | `HttpError?` | Apply and save main mobile APN configuration — panel main save carries `subcmd: 3`. |
| 227 | GET | `getDataSwitch` | `DataSwitch?` | Read mobile data switch (on/off) |
| 227 | POST | `setDataSwitch` | `HttpError?` | Apply and save mobile data switch (on/off) |
| 220 | GET | `getDataRoaming` | `DataRoaming?` | Read data roaming |
| 220 | POST | `setDataRoaming` | `HttpError?` | Apply and save data roaming |
| 48 | POST | `connectNetwork` | `HttpError?` | connect the mobile network |
| 49 | POST | `disconnectNetwork` | `HttpError?` | disconnect the mobile network |
| 3 | GET | `getDhcpConfig` | `DhcpConfig?` | Read DHCP server and LAN settings |
| 3 | POST | `setDhcpConfig` | `HttpError?` | Apply and save DHCP server and LAN settings — panel-exact keys only (app-only `mtu`/`relay_*`/`dns_domain_suffix`/`supportList` not sent); `dhcpServer` is sent as a number. |
| 115 | GET | `getStaticLease` | `StaticLease?` | Read static IP reservation (lease) |
| 115 | POST | `setStaticLease` | `HttpError?` | Apply and save static IP reservation (lease) |
| 24 | GET | `getIpMacBinding` | `IpMacBinding?` | Read IP-to-MAC binding |
| 24 | POST | `setIpMacBinding` | `HttpError?` | Apply and save IP-to-MAC binding |
| 20 | POST | `applyFilter` | `HttpError?` | apply firewall rules |
| 289 | GET | `getMultiDhcpConfig` | `MultiDhcpConfig?` | Read multiple DHCP servers |
| 289 | POST | `setMultiDhcpConfig` | `HttpError?` | Apply and save multiple DHCP servers |
| 290 | GET | `getVlanConfig` | `VlanConfig?` | Read VLAN tags and port binding |
| 290 | POST | `setVlanConfig` | `HttpError?` | Apply and save VLAN tags and port binding |
| 164 | GET | `getRouteTable` | `RouteTable?` | Read static route table |
| 164 | POST | `setRouteTable` | `HttpError?` | Apply and save static route table — body carries `success: true`; each entry sends boolean `valid` and `netmaskBits` computed from the netmask. |
| 258 | GET | `getArpAging` | `ArpAging?` | Read ARP aging time (`arpTime`) shown on the Routes screen. |
| 258 | POST | `setArpAging` | `HttpError?` | Apply ARP aging time (validated 5–86400 seconds). |
| 218 | GET | `getNetworkSetMode` | `NetworkSetMode?` | Read mobile network settings (auto-dial, flight mode, CA) |
| 222 | POST | `setAutoDial` | `HttpError?` | Mobile data connect/disconnect (`dialMode` `1` = connect, `0` = disconnect) — also drives the Overview connect/disconnect button and the data switch. |
| 226 | POST | `setFlightMode` | `HttpError?` | Apply and save flight mode |
| 337 | GET | `getTrafficLimit` | `TrafficLimit?` | Read traffic limit and usage cycle |
| 337 | POST | `setTrafficLimit` | `HttpError?` | Apply and save traffic limit and usage cycle — reset flow converts with panel multipliers (MB×1, GB×1024, TB×1048576), sets `statisticsReset: '1'`, and validates billing `startDate` 1–28. |
| 302 | GET | `getBroadbandConfig` | `BroadbandConfig?` | Read broadband WAN configuration (PPPoE etc.) |
| 302 | POST | `setBroadbandConfig` | `HttpError?` | Apply and save broadband WAN configuration (PPPoE etc.) — includes `networkMode`, `priorityStrategy`, `uisMode`, `wifiMode2/5`, `dhcpBackWs` and `vlanSw`+`vlanId`; `LinkMode`/`IpVersion`/`IpMode`/`Dhcpv6Mode` are dropdowns; backup DNS/gateway values are read-only (set via the DHCP backup switch). When `uisMode` is `1`, the app also posts cmd 255 `{sfpIpaSwitch: "0"}` like the panel. |
| 496 | GET | `getMultiWanConfig` | `MultiWanConfig?` | Read multiple WANs and priority |
| 496 | POST | `setMultiWanConfig` | `HttpError?` | Apply and save multiple WANs and priority — `multiWanNum` is read-only; keys matching ipversion/ipmode/dhcpv6 render as selects and NAT keys as on/off radios (dynamic-key payload). |
| 277 | GET | `getNetworkModeSwitch` | `NetworkModeSwitch?` | Read WAN network mode and related switches (277) |
| 277 | POST | `setNetworkModeSwitch` | `HttpError?` | Apply and save WAN network mode (277) — panel-exact payload (mode, strategy, router/APN/Wi-Fi binding bitmasks sized by `wanNum`/`apnNum`, wifi modes, read-only counters); app-only `ipPassSwitch`/`wanLinkDetectSwitch` are not sent. `priorityStrategy` is editable only in mixed modes (5/7) and forced otherwise. |
| 285 | GET | `getWanWlanMode` | `WlanWanMode?` | Read WLAN-as-WAN credentials (SSID/encryption/password) shown for modes 3/4. |
| 285 | POST | `setWanWlanMode` | `HttpError?` | Apply WLAN-as-WAN credentials. |
| 336 | GET | `getWanLinkDetect` | `WanLinkDetect?` | Read WAN link detection and DNS |
| 336 | POST | `setWanLinkDetect` | `HttpError?` | Apply and save WAN link detection and DNS — mode/action are dropdowns, `reboot_wait_time` is sent only for the reboot action, interval validated 1–1800s; `selectType`/`wan_mode`/`IpVersion`/`LinkMode` are read-only echoes. |

## WifiApi

2.4G/5G Wi-Fi, WPS and MAC filtering.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 209 | GET | `getWifiInfo` | `WifiInfo?` | Read 2.4G Wi-Fi information — `wifi_ssid` is empty in this payload on this firmware, so it is filled from the base64 `ssid` of the wireless configuration. |
| 210 | GET | `getWifi5gInfo` | `WifiInfo?` | Read 5G Wi-Fi information — Same empty-`wifi_ssid` fallback: 5G wireless config main slot, then combined config `ssid5G`. |
| 417 | GET | `getWifiInitStatus` | `WifiInitStatus?` | Read Wi-Fi init status (`wifiStatus`) — checked before every Wi-Fi save, like the panel gate. |
| 80 | GET | `getInitPage` | `InitPage?` | Read init-page flags (`wlan5g_preferred`) used to show the 2.4G same-SSID option. |
| 224 | GET | `getWifiClients24` | `WifiClientList?` | Read connected 2.4G clients (`wlan24g_wifi_info`). |
| 225 | GET | `getWifiClients5g` | `WifiClientList?` | Read connected 5G clients (`wlan5g_wifi_info`). |
| 411 | GET | `getWirelessPower` | `WifiPower?` | Read Wi-Fi transmit power (`txPower`/`txPower5g`, percent). |
| 411 | POST | `setWirelessPower` | `HttpError?` | Apply one power choice (15/50/100%) to both bands (`{txPower, txPower5g}`). |
| 325 | GET | `getWpsSuccessState` | `WpsSuccessState?` | Read WPS success flag (`wps_is_success_state`) while polling after a random-PIN request. |
| 325 | POST | `clearWpsSuccessState` | `HttpError?` | Clear the WPS success flag after a successful connection. |
| — | GET | `getWlanPara` | `WlanPara?` | Fetch `/tmp_wlan_para.json` option lists (auth, country, tx power, work mode, bandwidth, channels); screens fall back to built-in labels when unavailable. |
| 2 | GET | `getWirelessConfig` | `WirelessConfig?` | Read 2.4G wireless settings — optional `subcmd` 0–3 slots and `wifi_advance: 1` panel info fields (work mode, channel, bandwidth, client link status). |
| 2 | POST | `setWirelessConfig` | `HttpError?` | Panel-exact save `{wifiOpen, broadcast, ssid, key, authenticationType[, wifiSames], subcmd}` (main=0, slots=1–3). |
| 211 | GET | `getWireless5gConfig` | `Wireless5gConfig?` | Read 5G wireless settings — optional slot `subcmd` and `wifi_advance: 1` info fields. |
| 211 | POST | `setWireless5gConfig` | `HttpError?` | Panel-exact 5G main save; slot saves omit `wifiSames`; same-SSID propagates `wifiOpen_24`/`broadcast_24` to 2.4G. |
| 230 | GET | `getWirelessAdvance` | `WirelessAdvance?` | Read 2.4G wireless advanced settings (incl. `connectNum`, `maxNum24Limit`). |
| 230 | POST | `setWirelessAdvance` | `HttpError?` | Apply and save 2.4G wireless advanced settings (string `'1'`/`'0'` switches). |
| 231 | GET | `getWireless5gAdvance` | `Wireless5gAdvance?` | Read 5G wireless advanced settings (incl. `connectNum`, `maxNumLimit`, inverted `dfsSwitch`). |
| 231 | POST | `setWireless5gAdvance` | `HttpError?` | Apply and save 5G wireless advanced settings — `dfsSwitch` uses inverted panel wire semantics (`'0'` = enabled). |
| 242 | GET | `getWlan5gTpc` | `Wlan5gTpc?` | Read 5G transmit power control (TPC) — saved independently from the other 5G advance settings. |
| 242 | POST | `setWlan5gTpc` | `HttpError?` | Apply and save 5G transmit power control (TPC) |
| 132 | GET | `getWpsConfig` | `WpsConfig?` | Read WPS settings — `subcmd` 0 = 2.4G, 1 = 5G. |
| 132 | POST | `setWpsConfig` | `HttpError?` | Apply WPS switch for the selected band (`wlan2g_wps_switch` / `wlan5g_wps_switch`). |
| 243 | GET | `setWpsPin` | `HttpError?` | Send WPS PIN (`subcmd` 0/1 with `wpsPin`) or trigger PBC (`subcmd` 2/3, no PIN) — panel sends these without `method`, i.e. GET. |
| 244 | POST | `openRandomPin` | `CommandResult?` | Generate a random WPS PIN (`random_ping` in payload); 5G passes `wpsType: 1`. |
| 278 | GET | `getMacFilter` | `MacFilterConfig?` | Read Wi-Fi MAC filter (`subcmd` 1 = 2.4G, 0 = 5G) |
| 278 | POST | `setMacFilter` | `HttpError?` | Apply and save Wi-Fi MAC filter |

## RadioApi

Mobile radio: signal, band/cell/operator lock, scans and SIM.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 205 | GET | `getNetworkSignal` | `NetworkSignal?` | Read network signal strength — Full panel sysInfo payload (4G/5G paired RSRP/RSSI/RSRQ/SINR/PCI/EARFCN/ENODEBID/CELL_ID/CQI/MCS/bandwidth/QAM/rank/TAC, ECGI/NCGI, signal_lvl, dial_time, flow counters, 3G branch fields). |
| 256 | GET | `getNetworkMode` | `NetworkMode?` | Read network mode — Includes `display_mode` hex support mask used to build the mode dropdown (TDD/FDD bits extracted, largest supported value labelled Auto, like the panel). |
| 256 | POST | `setNetworkMode` | `HttpError?` | Apply and save network mode (selected dropdown value). |
| 161 | GET | `getBandLock` | `BandLock?` | Read 4G/5G band lock — Provides the all_band_4g/all_band_5g support masks and the current band_4g_mask/band_5g_mask selection. |
| 161 | POST | `setBandLock` | `HttpError?` | Apply and save 4G/5G band lock — Band masks are BigInt (bit i = Band i+1); unknown bits outside the support mask are preserved. |
| 160 | GET | `getCellLock` | `PhyCellLock?` | Read physical cell lock state for 4G+5G (lock switches, freq/PCI/band lists, lock flags, current FREQ/PCI) — No `subcmd`: sending `subcmd: 0` returns only the 4G subset. |
| 160 | POST | `setCellLock` | `HttpError?` | Apply and save 4G physical cell lock (`subcmd: 0`, `lte_lock_*` fields) |
| 160 | POST | `setCellLock5g` | `HttpError?` | Apply and save 5G physical cell lock (`subcmd: 1`, `nr_lock_*` fields incl. `nr_lock_cell_band`) |
| 282 | GET | `getNeighborCells` | `NeighborCell?` | Read stored neighbor cells (`lte_info`/`nr_info` rows exposed as typed `lteCells`/`nrCells`) |
| 342 | POST | `scanNeighborCells` | `PciScan?` | Scan neighbor cells like the web panel PCI scan: default scans the neighborhood, `scanAll: true` sends `sccan_pci: 1` (disconnect-and-scan-all). Result is comma-list fields (`pcid_4g`/`rsrp_4g`/`earfcn_4g`/`eci`, `pcid_5g`/`rsrp_5g`/`earfcn_5g`/`nci`) exposed as typed `cells4g`/`cells5g`; receive timeout raised to 200s like the panel. |
| 270 | POST | `sendAtCommand` | `AtCommand?` | send AT command (output displayed) |
| 228 | POST | `selectOperator` | `CommandResult?` | manual operator selection (result displayed) |
| 228 | GET | `getPlmnScanList` | `PlmnScan?` | Read scanned PLMN list |
| 228 | POST | `scanPlmn` | `PlmnScan?` | scan operator PLMNs (result displayed) |
| 219 | GET | `getPlmnLock` | `PlmnLock?` | Read PLMN lock (preferred operator) |
| 219 | POST | `setPlmnLock` | `HttpError?` | Apply and save PLMN lock (preferred operator) |
| 134 | GET | `getSimStatus` | `SimStatus?` | Read SIM card and PIN status |
| 51 | POST | `sendModemPin` | `HttpError?` | SIM PIN/PUK operations (enable/change/unblock) |
| 340 | GET | `getUnlockSim` | `UnlockSim?` | Read unlock SIM with NCK/PUK code |
| 246 | GET | `getCardType` | `CardType?` | Read current card type (`current_card_type`: 0=SIM, 1=eSIM). |
| 246 | POST | `setCardType` | `CommandResult?` | Switch SIM/eSIM card type — panel checks response `flag == "1"` before reloading. |
| 340 | POST | `unlockSim` | `HttpError?` | unlock SIM with NCK/PUK code |
| 288 | POST | `rescanNetwork` | `HttpError?` | rescan the mobile network |

## SmsApi

SMS, phonebook and SMS settings.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 12 | GET | `getSmsInfo` | `SmsInfo?` | Read SMS info (read/unread counts etc.) |
| 12 | GET | `getSmsList` | `SmsList?` | Read SMS inbox/outbox list — The sms_list payload is a comma-separated base64 string parsed into SmsEntry items (subcmd 0=inbox, 1=outbox). |
| 12 | POST | `markSmsRead` | `HttpError?` | mark SMS as read (single or all) — Cmd 12 with a single index, or "READ ALL" for all messages. |
| 14 | POST | `deleteSms` | `HttpError?` | Delete SMS message(s) — `index` is a single index, a comma-joined selection, or `DELETE ALL`; `subcmd` selects the mailbox (0 inbox / 1 outbox) like the panel. |
| 13 | POST | `sendSms` | `HttpError?` | send SMS (body base64-encoded) — The message text is sent base64-encoded in content. |
| 350 | POST | `sendUssd` | `CommandResult?` | Send USSD code (`ussd_code`, `subcmd: "0"`); success is `message == "0"`, `507` is timeout — then `getUssdResult` polls after 3s. |
| 350 | GET | `getUssdResult` | `UssdResult?` | Read USSD result — `message` is UTF-16BE hex (decoded client-side like the panel, skipping `0009`/`0000` groups); `need_reply` drives the reply field. |
| 350 | POST | `cancelUssd` | `CommandResult?` | Cancel the running USSD session (`subcmd: "1"`). |
| 16 | GET | `getSmsSetting` | `SmsSetting?` | Read SMS settings (SMSC, limits, redirect) |
| 16 | POST | `setSmsSetting` | `HttpError?` | Apply and save SMS settings like the panel: only `smsSw` + `maxSize` always, `dmCsca` only when editable (`smscSw == '1'`); `smscSw`/redirect keys are never sent. |
| 361 | GET | `getPhoneBook` | `PhoneBook?` | Read SMS phonebook — `group` param switches to `subcmd: 1` group filter; totals from `dev_used_record_number`/`dev_max_record_number`. |
| 362 | POST | `deletePhoneBookAll` | `HttpError?` | Delete all phonebook contacts (`subcmd: 2`, `del_all_location: 1`) or one group (`subcmd: 1`, `del_all_location: 3`). |
| 360 | POST | `setPhoneBook` | `HttpError?` | Apply and save SMS phonebook |
| 362 | POST | `deletePhoneBook` | `HttpError?` | delete phonebook contact |

## FirewallApi

Firewall, access rules and filters.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 367 | GET | `getFirewallSwitch` | `FirewallSwitch?` | Read master firewall switch |
| 367 | POST | `setFirewallSwitch` | `HttpError?` | Apply and save master firewall switch + level (`low`/`medium`/`high`), like the panel. |
| 172 | GET | `getDmz` | `Dmz?` | Read DMZ and its IP |
| 172 | POST | `setDmz` | `HttpError?` | Apply and save DMZ and its IP |
| 334 | GET | `getRemoteWebPort` | `RemoteWebPort?` | Read remote web/HTTPS panel ports |
| 334 | POST | `setRemoteWebPort` | `HttpError?` | Apply and save the remote web port — like the panel, only the one key for the active `http_type` (`remotePort` or `remoteHttpsPort`) is sent. |
| 333 | GET | `getUpnpStatus` | `UpnpStatus?` | Read UPnP |
| 333 | POST | `setUpnpStatus` | `HttpError?` | Apply and save UPnP |
| 275 | GET | `getDdos` | `Ddos?` | Read DDoS / flood protection |
| 275 | POST | `setDdos` | `HttpError?` | Apply and save DDoS / flood protection |
| 345 | GET | `getSimpleAccess` | `SimpleAccess?` | Read simple access (ICMP and web login from LAN/WAN) |
| 345 | POST | `setSimpleAccess` | `HttpError?` | Apply and save simple access (ICMP and web login from LAN/WAN) |
| 391 | GET | `getParentControl` | `ParentControl?` | Read parental control |
| 391 | POST | `setParentControl` | `HttpError?` | Apply and save parental control |
| 27 | GET | `getPortForward` | `PortForward?` | Read port forwarding |
| 27 | POST | `setPortForward` | `HttpError?` | Apply and save port forwarding |
| 400 | GET | `getSystemPort` | `SystemPort?` | Read system ports for remote management |
| 32 | GET | `getIpPortFilter` | `IpPortFilter?` | Read IP/port filter |
| 32 | POST | `setIpPortFilter` | `HttpError?` | Apply and save IP/port filter |
| 23 | GET | `getMacFilterRules` | `FirewallMacFilter?` | Read firewall MAC filter rules |
| 23 | POST | `setMacFilterRules` | `HttpError?` | Apply and save firewall MAC filter rules |
| 21 | GET | `getPortFilter` | `PortFilter?` | Read port filter |
| 21 | POST | `setPortFilter` | `HttpError?` | Apply and save port filter |
| 26 | GET | `getUrlFilter` | `UrlFilter?` | Read URL filter |
| 26 | POST | `setUrlFilter` | `HttpError?` | Apply and save URL filter |
| 28 | GET | `getDefaultFilter` | `DefaultFilter?` | Read default IP/port filter policy |
| 28 | POST | `setDefaultFilter` | `HttpError?` | Apply and save default IP/port filter policy |
| 30 | GET | `getMacDefaultFilter` | `MacDefaultFilter?` | Read default MAC filter policy |
| 30 | POST | `setMacDefaultFilter` | `HttpError?` | Apply and save default MAC filter policy |
| 29 | GET | `getUrlDefaultFilter` | `UrlDefaultFilter?` | Read default URL filter policy |
| 29 | POST | `setUrlDefaultFilter` | `HttpError?` | Apply and save default URL filter policy |
| 25 | GET | `getSpeedLimit` | `SpeedLimit?` | Read speed limit |
| 25 | POST | `setSpeedLimit` | `HttpError?` | Apply and save speed limit |
| 506 | GET | `getGameTraffic` | `GameTraffic?` | Read game traffic classification |
| 506 | POST | `setGameTraffic` | `HttpError?` | Apply and save game traffic classification |
| 31 | GET | `getAclFilter` | `AclFilter?` | Read ACL filter rules (`datas` entries with protocol/ippro/srcIp/destIp/remark/enableLink/enableRule). |
| 31 | POST | `setAclFilter` | `HttpError?` | Apply and save ACL filter rules. |
| 83 | GET | `getStaticArpBinding` | `StaticArpBinding?` | Read static ARP binding rules. |
| 83 | POST | `setStaticArpBinding` | `HttpError?` | Apply and save static ARP binding rules. |
| 383 | GET | `getParentalUrl` | `ParentalUrl?` | Read parental URL control rules. |
| 383 | POST | `setParentalUrl` | `HttpError?` | Apply and save parental URL control rules. |
| 385 | GET | `getParentalTime` | `ParentalTime?` | Read parental time control rules (scheduleDays CSV). |
| 385 | POST | `setParentalTime` | `HttpError?` | Apply and save parental time control rules. |
| 382 | GET | `getParentalSpeed` | `ParentalSpeed?` | Read parental speed limit rules. |
| 382 | POST | `setParentalSpeed` | `HttpError?` | Apply and save parental speed limit rules. |
| 20 | POST | `applyFilter` | `HttpError?` | apply firewall rules |

## AdvanceApi

Advanced panel features: management, platforms, VPN and voice.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 235 | GET | `getDisplaySolution` | `DisplaySolution?` | Read display solution (buffer A–D) |
| 235 | POST | `setDisplaySolution` | `HttpError?` | Apply and save display solution (buffer A–D) |
| 287 | GET | `getUeConfig` | `UeConfig?` | Read UE configuration (LTE/NR/SRS switches) |
| 287 | POST | `setUeConfig` | `HttpError?` | Apply and save UE configuration (LTE/NR/SRS switches) |
| 293 | GET | `getRsrpThreshold` | `RsrpThreshold?` | Read RSRP threshold |
| 293 | POST | `setRsrpThreshold` | `HttpError?` | Apply and save RSRP threshold |
| 372 | GET | `getWarmControl` | `WarmControl?` | Read temperature/fan control |
| 372 | POST | `setWarmControl` | `HttpError?` | Apply and save temperature/fan control |
| 371 | GET | `getSleepSettings` | `SleepSettings?` | Read device sleep/idle time |
| 371 | POST | `setSleepSettings` | `HttpError?` | Apply and save device sleep/idle time |
| 344 | GET | `getSnmp` | `Snmp?` | Read SNMP settings |
| 344 | POST | `setSnmp` | `HttpError?` | Apply and save SNMP settings |
| 212 | GET | `getTr069` | `Tr069?` | Read TR-069 (ACS) settings |
| 212 | POST | `setTr069` | `HttpError?` | Apply and save TR-069 (ACS) settings |
| 482 | GET | `getTr369` | `Tr369?` | Read TR-369 settings |
| 482 | POST | `setTr369` | `HttpError?` | Apply and save TR-369 settings |
| 468 | GET | `getPortal` | `Portal?` | Read Portal/captive settings |
| 468 | POST | `setPortal` | `HttpError?` | Apply and save Portal/captive settings |
| 252 | GET | `getOneNet` | `OneNet?` | Read OneNet platform |
| 252 | POST | `setOneNet` | `HttpError?` | Apply and save OneNet platform |
| 257 | GET | `getDmPlatform` | `DmPlatform?` | Read device management (DM) platform |
| 257 | POST | `setDmPlatform` | `HttpError?` | Apply and save device management (DM) platform |
| 271 | GET | `getTelecomDm` | `TelecomDm?` | Read Telecom DM platform |
| 271 | POST | `setTelecomDm` | `HttpError?` | Apply and save Telecom DM platform |
| 339 | GET | `getLinkDm` | `LinkDm?` | Read Link DM platform |
| 339 | POST | `setLinkDm` | `HttpError?` | Apply and save Link DM platform |
| 299 | GET | `getMqttSettings` | `MqttSettings?` | Read MQTT settings |
| 299 | POST | `setMqttSettings` | `HttpError?` | Apply and save MQTT settings |
| 251 | GET | `getIpPassthrough` | `IpPassthrough?` | Read IP passthrough |
| 251 | POST | `setIpPassthrough` | `HttpError?` | Apply and save IP passthrough |
| 458 | GET | `getMultiIpPassthrough` | `MultiIpPassthrough?` | Read multiple IP passthroughs |
| 458 | POST | `setMultiIpPassthrough` | `HttpError?` | Apply and save multiple IP passthroughs |
| 221 | GET | `getDdns` | `Ddns?` | Read DDNS settings |
| 221 | POST | `setDdns` | `HttpError?` | Apply and save DDNS settings |
| 426 | GET | `getSipAlg` | `SipAlg?` | Read SIP ALG settings |
| 426 | POST | `setSipAlg` | `HttpError?` | Apply and save SIP ALG settings |
| 341 | GET | `getPciLock` | `PciLock?` | Read PCI lock (allowed 4G/5G PCI list) |
| 341 | POST | `setPciLock` | `HttpError?` | Apply and save PCI lock (allowed 4G/5G PCI list) |
| 363 | GET | `getAntennaStatus` | `AntennaStatus?` | Read antenna status |
| 272 | GET | `getVpnGeneric` | `VpnGeneric?` | Read generic VPN (PPTP/L2TP etc.) |
| 272 | POST | `setVpnGeneric` | `HttpError?` | Apply and save generic VPN (PPTP/L2TP etc.) |
| 279 | GET | `getL2tpv3` | `L2tpv3?` | Read L2TPv3 tunnel and its entries |
| 279 | POST | `setL2tpv3` | `HttpError?` | Apply and save L2TPv3 tunnel and its entries |
| 260 | GET | `getGre` | `Gre?` | Read GRE tunnel |
| 260 | POST | `setGre` | `HttpError?` | Apply and save GRE tunnel |
| 332 | GET | `getVxlan` | `Vxlan?` | Read VXLAN tunnel |
| 332 | POST | `setVxlan` | `HttpError?` | Apply and save VXLAN tunnel |
| 294 | GET | `getVoiceAdvance` | `VoiceAdvance?` | Read advanced voice/VoIP settings |
| 294 | POST | `setVoiceAdvance` | `HttpError?` | Apply and save advanced voice/VoIP settings |
| 295 | GET | `getVoiceBasic` | `VoiceBasic?` | Read basic voice/VoLTE/VoIP settings |
| 295 | POST | `setVoiceBasic` | `HttpError?` | Apply and save basic voice/VoLTE/VoIP settings |
| 297 | GET | `getVoipAdvance` | `VoipAdvance?` | Read advanced VoIP/SIP settings |
| 297 | POST | `setVoipAdvance` | `HttpError?` | Apply and save advanced VoIP/SIP settings |
| 281 | GET | `getIpsec` | `Ipsec?` | Read IPsec tunnel |
| 281 | POST | `setIpsec` | `HttpError?` | Apply and save IPsec tunnel |
| 281 | GET | `getIpsecStatus` | `IpsecStatus?` | Read IPsec connection status |
| 342 | POST | `scanPci` | `PciScan?` | Scan nearby cells like the panel PCI scan — default neighborhood scan, `scanAll: true` sends `sccan_pci: 1` (disconnect scan); 200s timeout; results shown as typed `cells4g`/`cells5g` on the PCI lock screen. |
| 363 | POST | `setAntennaDirection` | `CommandResult?` | Set antenna direction (`subcmd: 2`, `mamualDirection` panel typo preserved); panel checks response `flag == "0"`. |
| 254 | GET | `getSliceConfig` | `SliceConfig?` | Read network slicing config. |
| 254 | POST | `setSliceConfig` | `HttpError?` | Apply slicing config — only `slice_sw` when off, like the panel. |
| 247 | GET | `getEsimInfo` | `EsimInfo?` | Read eSIM info (vendor, EID, ICCID, IMEI, status). |
| 249 | GET | `resetEsimInfo` | `CommandResult?` | Reset eSIM profile — panel checks `flag`/`isSuccess` codes. |
| 250 | GET | `downloadEsimInfo` | `CommandResult?` | Download eSIM profile — panel checks `flag`/`isSuccess` codes. |
| 261 | GET | `getEsimUrlSetting` | `EsimUrlSetting?` | Read eSIM server URL. |
| 261 | POST | `setEsimUrlSetting` | `HttpError?` | Save eSIM server URL. |
| 314 | GET | `getMeshSetting` | `MeshSetting?` | Read mesh switch/role/current mode (`networking: "0"`). |
| 314 | POST | `setMeshSetting` | `HttpError?` | Apply mesh switch + role. |
| 425 | GET | `getVpnOnlyOne` | `VpnOnlyOne?` | Read which VPN tunnel types are active (mutual-exclusion guard). |
| 398 | GET | `getL2tpv3Status` | `L2tpv3Status?` | Read L2TPv3 tunnel status bitmask. |

## SystemApi

System: device info, APN, security, date/time, services, logs, network tools, upgrade and danger zone.

| Cmd | Method | API Function | Return Model | Purpose |
|---:|---|---|---|---|
| 6 | POST | `rebootDevice` | `HttpError?` | reboot the device — Dangerous operation; never run in live tests. |
| * | * | `sendCommand` | `CommandResult?` | send a user-supplied custom command — No fixed cmd number; the command id and body are supplied by the user (Advanced tool). |
| 102 | GET | `getChangePasswdInfo` | `CommandResult?` | Read change-password form info |
| 102 | POST | `setChangePasswd` | `HttpError?` | Apply and save change panel login password — Old/new passwords are sent base64-encoded. |
| 98 | GET | `getChangeUsernameInfo` | `CommandResult?` | Read change-username form info |
| 98 | POST | `setChangeUsername` | `HttpError?` | Apply and save change panel login username |
| 97 | POST | `setLanguage` | `HttpError?` | Apply and save panel language in firmware |
| 11 | GET | `getDateTime` | `DateTimeSettings?` | Read system date/time and NTP servers |
| 11 | POST | `setDateTime` | `HttpError?` | Apply and save system date/time and NTP servers — The web panel posts `datetime` as MMDDHHMMYYYY (no seconds) alongside `timezone` (UTC± wire values, e.g. `UTC-3:30` for GMT+3:30); the app sends that plus the legacy `systime` string (`YYYY-MM-DD HH:MM:SS`). |
| 321 | POST | `syncClientTime` | `HttpError?` | sync clock with client time |
| 351 | GET | `getDstSettings` | `DstSettings?` | Read daylight saving time (DST) |
| 351 | POST | `setDstSettings` | `HttpError?` | Apply and save daylight saving time (DST) |
| 237 | GET | `getAdbSwitch` | `AdbSwitch?` | Read ADB on/off switch |
| 237 | POST | `setAdbSwitch` | `HttpError?` | Apply and save ADB on/off switch |
| 236 | GET | `getModemLogSwitch` | `ModemLogSwitch?` | Read modem log switch and output mode |
| 236 | POST | `setModemLogSwitch` | `HttpError?` | Apply and save modem log switch and output mode |
| 234 | GET | `getSysService` | `SysService?` | Read system services (telnet etc.) — Cmd 234 (Telnet) returns LIMITED_ACCESS on the user build with a level-1 account. |
| 234 | POST | `setSysService` | `HttpError?` | Apply and save system services (telnet etc.) — Cmd 234; LIMITED_ACCESS on this firmware/account (live observation). |
| 409 | GET | `getSshSettings` | `SshSettings?` | Read SSH service — Cmd 409 (SSH) returns LIMITED_ACCESS on the user build with a level-1 account. |
| 409 | POST | `setSshSettings` | `HttpError?` | Apply and save SSH service — Cmd 409; LIMITED_ACCESS on this firmware/account (live observation). |
| 262 | GET | `getCommLogBackup` | `CommLogBackup?` | Read communication log backup |
| 262 | POST | `setCommLogBackup` | `HttpError?` | Apply and save communication log backup |
| 328 | GET | `getUnormalReboot` | `UnormalReboot?` | Read reboot on abnormal system state |
| 328 | POST | `setUnormalReboot` | `HttpError?` | Apply and save reboot on abnormal system state |
| 268 | GET | `getTr069LogSwitch` | `Tr069LogSwitch?` | Read TR-069 log switch |
| 268 | POST | `setTr069LogSwitch` | `HttpError?` | Apply and save TR-069 log switch |
| 112 | POST | `restoreFactory` | `HttpError?` | restore factory defaults — Dangerous operation; never run in live tests. |
| 255 | GET | `getSfpIpa` | `SfpIpa?` | Read SFP IPA mode |
| 255 | POST | `setSfpIpa` | `HttpError?` | Apply and save SFP IPA mode |
| 378 | GET | `getLightsOut` | `LightsOut?` | Read device lights-off schedule |
| 378 | POST | `setLightsOut` | `HttpError?` | Apply and save device lights-off schedule |
| 503 | GET | `getWifiSchedule` | `WifiSchedule?` | Read Wi-Fi on/off schedule |
| 503 | POST | `setWifiSchedule` | `HttpError?` | Apply and save Wi-Fi on/off schedule |
| 263 | GET | `getRestartTimer` | `RestartTimer?` | Read scheduled weekly restart |
| 263 | POST | `setRestartTimer` | `HttpError?` | Apply and save scheduled weekly restart |
| 322 | GET | `getLogInfo` | `LogInfo?` | Read system log settings (level and size) |
| 322 | POST | `setLogInfo` | `HttpError?` | Apply and save system log settings (level and size) |
| 245 | GET | `getRemoteCapture` | `RemoteCapture?` | Read remote capture (rpcapd) |
| 245 | POST | `setRemoteCapture` | `HttpError?` | Apply and save remote capture (rpcapd) |
| 484 | GET | `getSelfCheck` | `SelfCheck?` | Read device self-check items (typed `SelfCheck` rows; assert/AT flags shown as Normal/Abnormal like the panel). The panel only GETs — there is no run POST. |
| 240 | GET | `getAutoUpgrade` | `AutoUpgrade?` | Read automatic firmware upgrade |
| 240 | POST | `setAutoUpgrade` | `HttpError?` | Apply and save automatic firmware upgrade — panel posts only `autoValue`. |
| 238 | GET | `getDetectionVersion` | `DetectionVersion?` | Check for a new firmware version (`get_version`/`ver`/`realver`/`url`/`auto_grade`). |
| 239 | POST | `upgradeImmediately` | `CommandResult?` | Start online upgrade (`subcmd: 1`), then `pollUpgradeStatus` GETs progress (`upgrade_from_web`: 2 downloading, 3 upgrading, 4 failed, 5 done, 7 already). |
| 5 | POST | `uploadRouterFile` | `CommandResult?` | Upload a file (firmware/config) as multipart field `fp` with session query params, like the panel SysUtil.upload. |
| 106 | POST | `updatePartial` | `CommandResult?` | Apply uploaded firmware (`fileName`); panel checks `message == "0"`. |
| 184 | POST | `configUpdate` | `HttpError?` | Apply uploaded config file (`fileName`, `isZip`). |
| 199 | POST | `configLoader` | `HttpError?` | Load imported config (`configFile`). |
| 180 | POST | `exportConfig` | `HttpError?` | Generate config export file on the router, then download it. |
| 241 | POST | `exportSysLog` | `HttpError?` | Generate sys-log archive, then download it. |
| 366 | POST | `exportHwSecurityLog` | `HttpError?` | Generate HW security log archive, then download it. |
| 480 | GET | `getFota` | `Fota?` | Read FOTA server settings and update check |
| 480 | POST | `setFota` | `HttpError?` | Apply and save FOTA server settings and update check |
| 266 | GET | `getLteCalibration` | `LteCalibration?` | Read LTE calibration values |
| 267 | GET | `getNrCalibration` | `NrCalibration?` | Read NR (5G) calibration |
| 421 | GET | `getWcdmaCalibration` | `WcdmaCalibration?` | Read WCDMA calibration |
| 273 | GET | `getEndcInfo` | `EndcInfo?` | Read ENDC info (dual LTE+5G connectivity) |
| 274 | GET | `getMountInfo` | `MountInfo?` | Read partition/mount information — `mount_info` parsed into typed rows (source/target/fstype/options; list payloads and `mount`-style text lines both supported). |
| 17 | GET | `getSysLog` | `CommandResult?` | Read system log text (displayed newest-first like the panel). |
| 17 | POST | `clearSysLog` | `HttpError?` | Clear the system log. |
| 204 | GET | `getFileData` | `CommandResult?` | Read read a system file (logs etc.) by url — Reads a text file by url; a NO_AUTH response here specifically notifies the SessionGuard. |
| 168 | POST/GET | `sendNetworkTool` | `CommandResult?` | network tool by subcmd (ping/trace/tcpdump etc.) — The subcmd selects the tool (ping etc.); isPost decides the body method. |
| 130 | GET | `getMultiApn` | `MultiApn?` | Read multiple mobile APNs |
| 130 | POST | `setMultiApn` | `HttpError?` | Apply and save multiple mobile APNs |
| 248 | GET | `getApnInfoProcess` | `ApnInfoProcess?` | Read main-APN list (`apn_list`: profile name, APN name, slot number) used by the move-to-multi-APN flow. |
| 437 | POST | `moveMainApn` | `HttpError?` | Move a main APN into the multi-APN list — body `{apnNo, oldApnName}`; the app first re-reads cmd 248 and picks the first free slot number, like the panel. |
