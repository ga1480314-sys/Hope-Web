package org.apache.tools.ant.util.java15;

import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.SocketAddress;
import java.net.URI;
import java.net.URISyntaxException;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class ProxyDiagnostics {
    public static final String DEFAULT_DESTINATION = "https://ant.apache.org/";
    private URI destURI;

    public ProxyDiagnostics(String str) {
        try {
            this.destURI = new URI(str);
        } catch (URISyntaxException e) {
            throw new BuildException(e);
        }
    }

    public ProxyDiagnostics() {
        this(DEFAULT_DESTINATION);
    }

    public String toString() {
        ProxySelector proxySelector = ProxySelector.getDefault();
        StringBuilder sb = new StringBuilder();
        for (Proxy proxy : proxySelector.select(this.destURI)) {
            SocketAddress socketAddressAddress = proxy.address();
            if (socketAddressAddress == null) {
                sb.append("Direct connection\n");
            } else {
                sb.append(proxy);
                if (socketAddressAddress instanceof InetSocketAddress) {
                    InetSocketAddress inetSocketAddress = (InetSocketAddress) socketAddressAddress;
                    sb.append(' ');
                    sb.append(inetSocketAddress.getHostName());
                    sb.append(':');
                    sb.append(inetSocketAddress.getPort());
                    if (inetSocketAddress.isUnresolved()) {
                        sb.append(" [unresolved]");
                    } else {
                        InetAddress address = inetSocketAddress.getAddress();
                        sb.append(" [");
                        sb.append(address.getHostAddress());
                        sb.append(']');
                    }
                }
                sb.append('\n');
            }
        }
        return sb.toString();
    }
}
