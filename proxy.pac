// Serve this up by running:
// python -m http.server 18181

// Then System Preferences->Network->ethernet->Advanced->Proxies
// Automatic Proxy Config: http://localhost:18181/proxy.pac

function FindProxyForURL(url, host) {
    alert(`${host} = ${dnsResolve(host)}`)
//    if (shExpMatch(host, "ailogin1.aws-arlut.net:9000"))
//        return "SOCKS5 localhost:9000";
    if (shExpMatch(host, "*.aws-arlut.net") ||
        isInNet(host, "10.15.0.0", "255.255.0.0") ||
        isInNet(host, "100.126.0.0", "255.255.0.0") ||
        shExpMatch(host,"*.arlut.utexas.edu"))
    {
        alert(`sending ${host} to 8080}`)
        return "SOCKS5 localhost:8080"
    }
    if (isInNet(host, "10.0.0.0", "255.255.255.0")||
        isInNet(host, "10.10.0.0", "255.255.255.0"))
    {
        alert('sending ${host} to 8081')
        return "SOCKS5 localhost:8081"
    }
    return "DIRECT";
}
