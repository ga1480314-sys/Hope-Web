package org.apache.tools.ant.taskdefs.condition;

import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.ProtocolException;
import java.net.URL;
import java.net.URLConnection;
import java.util.Locale;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.taskdefs.Get;
import org.eclipse.jgit.util.HttpSupport;

/* JADX INFO: loaded from: classes2.dex */
public class Http extends ProjectComponent implements Condition {
    private static final String DEFAULT_REQUEST_METHOD = "GET";
    private static final int ERROR_BEGINS = 400;
    private static final String HTTP = "http";
    private static final String HTTPS = "https";
    private String spec = null;
    private String requestMethod = "GET";
    private boolean followRedirects = true;
    private int errorsBeginAt = ERROR_BEGINS;
    private int readTimeout = 0;

    public void setUrl(String str) {
        this.spec = str;
    }

    public void setErrorsBeginAt(int i) {
        this.errorsBeginAt = i;
    }

    public void setRequestMethod(String str) {
        this.requestMethod = str == null ? "GET" : str.toUpperCase(Locale.ENGLISH);
    }

    public void setFollowRedirects(boolean z) {
        this.followRedirects = z;
    }

    public void setReadTimeout(int i) {
        if (i >= 0) {
            this.readTimeout = i;
        }
    }

    @Override // org.apache.tools.ant.taskdefs.condition.Condition
    public boolean eval() throws BuildException {
        if (this.spec == null) {
            throw new BuildException("No url specified in http condition");
        }
        log("Checking for " + this.spec, 3);
        try {
            URL url = new URL(this.spec);
            try {
                URLConnection uRLConnectionOpenConnection = url.openConnection();
                if (!(uRLConnectionOpenConnection instanceof HttpURLConnection)) {
                    return true;
                }
                int iRequest = request((HttpURLConnection) uRLConnectionOpenConnection, url);
                log("Result code for " + this.spec + " was " + iRequest, 3);
                return iRequest > 0 && iRequest < this.errorsBeginAt;
            } catch (ProtocolException e) {
                throw new BuildException("Invalid HTTP protocol: " + this.requestMethod, e);
            } catch (IOException unused) {
                return false;
            }
        } catch (MalformedURLException e2) {
            throw new BuildException("Badly formed URL: " + this.spec, e2);
        }
    }

    private int request(HttpURLConnection httpURLConnection, URL url) throws IOException {
        httpURLConnection.setRequestMethod(this.requestMethod);
        httpURLConnection.setInstanceFollowRedirects(this.followRedirects);
        httpURLConnection.setReadTimeout(this.readTimeout);
        int responseCode = httpURLConnection.getResponseCode();
        if (this.followRedirects && Get.isMoved(responseCode)) {
            URL url2 = new URL(httpURLConnection.getHeaderField(HttpSupport.HDR_LOCATION));
            if (redirectionAllowed(url, url2)) {
                URLConnection uRLConnectionOpenConnection = url2.openConnection();
                if (uRLConnectionOpenConnection instanceof HttpURLConnection) {
                    log("Following redirect from " + url + " to " + url2);
                    return request((HttpURLConnection) uRLConnectionOpenConnection, url2);
                }
            }
        }
        return responseCode;
    }

    private boolean redirectionAllowed(URL url, URL url2) {
        if (url.equals(url2)) {
            return false;
        }
        if (url.getProtocol().equals(url2.getProtocol())) {
            return true;
        }
        if ("http".equals(url.getProtocol()) && HTTPS.equals(url2.getProtocol())) {
            return true;
        }
        log("Redirection detected from " + url.getProtocol() + " to " + url2.getProtocol() + ". Protocol switch unsafe, not allowed.");
        return false;
    }
}
