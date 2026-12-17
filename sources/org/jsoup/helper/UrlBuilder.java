package org.jsoup.helper;

import java.io.UnsupportedEncodingException;
import java.net.IDN;
import java.net.MalformedURLException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.net.URLDecoder;
import java.net.URLEncoder;
import javax.annotation.Nullable;
import kotlin.text.Typography;
import org.jsoup.Connection;
import org.jsoup.internal.StringUtil;

/* JADX INFO: loaded from: classes3.dex */
final class UrlBuilder {
    static final /* synthetic */ boolean $assertionsDisabled = false;

    @Nullable
    StringBuilder q;
    URL u;

    UrlBuilder(URL url) {
        this.u = url;
        if (url.getQuery() != null) {
            this.q = StringUtil.borrowBuilder().append(this.u.getQuery());
        }
    }

    URL build() {
        try {
            String aSCIIString = new URI(this.u.getProtocol(), this.u.getUserInfo(), IDN.toASCII(decodePart(this.u.getHost())), this.u.getPort(), decodePart(this.u.getPath()), null, null).toASCIIString();
            if (this.q != null || this.u.getRef() != null) {
                StringBuilder sbAppend = StringUtil.borrowBuilder().append(aSCIIString);
                if (this.q != null) {
                    sbAppend.append('?');
                    appendToAscii(StringUtil.releaseBuilder(this.q), true, sbAppend);
                }
                if (this.u.getRef() != null) {
                    sbAppend.append('#');
                    appendToAscii(this.u.getRef(), false, sbAppend);
                }
                aSCIIString = StringUtil.releaseBuilder(sbAppend);
            }
            URL url = new URL(aSCIIString);
            this.u = url;
            return url;
        } catch (UnsupportedEncodingException | MalformedURLException | URISyntaxException unused) {
            return this.u;
        }
    }

    void appendKeyVal(Connection.KeyVal keyVal) throws UnsupportedEncodingException {
        StringBuilder sb = this.q;
        if (sb == null) {
            this.q = StringUtil.borrowBuilder();
        } else {
            sb.append(Typography.amp);
        }
        this.q.append(URLEncoder.encode(keyVal.key(), DataUtil.UTF_8.name())).append('=').append(URLEncoder.encode(keyVal.value(), DataUtil.UTF_8.name()));
    }

    private static String decodePart(String str) {
        try {
            return URLDecoder.decode(str, DataUtil.UTF_8.name());
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }

    private static void appendToAscii(String str, boolean z, StringBuilder sb) throws UnsupportedEncodingException {
        for (int i = 0; i < str.length(); i++) {
            int iCodePointAt = str.codePointAt(i);
            if (iCodePointAt == 32) {
                sb.append(z ? '+' : "%20");
            } else if (iCodePointAt > 127) {
                sb.append(URLEncoder.encode(new String(Character.toChars(iCodePointAt)), DataUtil.UTF_8.name()));
            } else {
                sb.append((char) iCodePointAt);
            }
        }
    }
}
