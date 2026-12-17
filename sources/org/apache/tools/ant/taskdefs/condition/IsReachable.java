package org.apache.tools.ant.taskdefs.condition;

import java.io.IOException;
import java.net.InetAddress;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.UnknownHostException;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ProjectComponent;

/* JADX INFO: loaded from: classes2.dex */
public class IsReachable extends ProjectComponent implements Condition {
    public static final int DEFAULT_TIMEOUT = 30;
    public static final String ERROR_BAD_TIMEOUT = "Invalid timeout value";
    public static final String ERROR_BAD_URL = "Bad URL ";
    public static final String ERROR_BOTH_TARGETS = "Both url and host have been specified";
    public static final String ERROR_NO_HOSTNAME = "No hostname defined";
    public static final String ERROR_NO_HOST_IN_URL = "No hostname in URL ";
    public static final String ERROR_ON_NETWORK = "network error to ";

    @Deprecated
    public static final String METHOD_NAME = "isReachable";
    public static final String MSG_NO_REACHABLE_TEST = "cannot do a proper reachability test on this Java version";
    private static final int SECOND = 1000;
    private static final String WARN_UNKNOWN_HOST = "Unknown host: ";
    private String host;
    private int timeout = 30;
    private String url;

    public void setHost(String str) {
        this.host = str;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public void setTimeout(int i) {
        this.timeout = i;
    }

    private boolean isNullOrEmpty(String str) {
        return str == null || str.isEmpty();
    }

    @Override // org.apache.tools.ant.taskdefs.condition.Condition
    public boolean eval() throws BuildException {
        if (isNullOrEmpty(this.host) && isNullOrEmpty(this.url)) {
            throw new BuildException(ERROR_NO_HOSTNAME);
        }
        if (this.timeout < 0) {
            throw new BuildException(ERROR_BAD_TIMEOUT);
        }
        String host = this.host;
        if (!isNullOrEmpty(this.url)) {
            if (!isNullOrEmpty(this.host)) {
                throw new BuildException(ERROR_BOTH_TARGETS);
            }
            try {
                host = new URL(this.url).getHost();
                if (isNullOrEmpty(host)) {
                    throw new BuildException(ERROR_NO_HOST_IN_URL + this.url);
                }
            } catch (MalformedURLException e) {
                throw new BuildException(ERROR_BAD_URL + this.url, e);
            }
        }
        log("Probing host " + host, 3);
        boolean zIsReachable = false;
        try {
            InetAddress byName = InetAddress.getByName(host);
            log("Host address = " + byName.getHostAddress(), 3);
            try {
                zIsReachable = byName.isReachable(this.timeout * 1000);
            } catch (IOException e2) {
                log(ERROR_ON_NETWORK + host + ": " + e2.toString());
            }
            log("host is" + (zIsReachable ? "" : " not") + " reachable", 3);
            return zIsReachable;
        } catch (UnknownHostException unused) {
            log(WARN_UNKNOWN_HOST + host);
            return false;
        }
    }
}
