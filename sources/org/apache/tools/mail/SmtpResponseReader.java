package org.apache.tools.mail;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import org.apache.commons.lang3.StringUtils;

/* JADX INFO: loaded from: classes2.dex */
public class SmtpResponseReader {
    protected BufferedReader reader;

    public SmtpResponseReader(InputStream inputStream) {
        this.reader = null;
        this.reader = new BufferedReader(new InputStreamReader(inputStream));
    }

    public String getResponse() throws IOException {
        StringBuilder sb = new StringBuilder();
        String line = this.reader.readLine();
        if (line != null && line.length() >= 3) {
            sb.append((CharSequence) line, 0, 3);
            sb.append(StringUtils.SPACE);
        }
        while (line != null) {
            appendTo(sb, line);
            if (!hasMoreLines(line)) {
                break;
            }
            line = this.reader.readLine();
        }
        return sb.toString().trim();
    }

    public void close() throws IOException {
        this.reader.close();
    }

    protected boolean hasMoreLines(String str) {
        return str.length() > 3 && str.charAt(3) == '-';
    }

    private static void appendTo(StringBuilder sb, String str) {
        if (str.length() > 4) {
            sb.append(str.substring(4)).append(' ');
        }
    }
}
