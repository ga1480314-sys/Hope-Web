package org.apache.tools.ant.util;

import java.io.IOException;
import java.io.Reader;
import org.apache.tools.ant.ProjectComponent;

/* JADX INFO: loaded from: classes2.dex */
public class StringTokenizer extends ProjectComponent implements Tokenizer {
    private static final int NOT_A_CHAR = -2;
    private String intraString = "";
    private int pushed = -2;
    private char[] delims = null;
    private boolean delimsAreTokens = false;
    private boolean suppressDelims = false;
    private boolean includeDelims = false;

    public void setDelims(String str) {
        this.delims = StringUtils.resolveBackSlash(str).toCharArray();
    }

    public void setDelimsAreTokens(boolean z) {
        this.delimsAreTokens = z;
    }

    public void setSuppressDelims(boolean z) {
        this.suppressDelims = z;
    }

    public void setIncludeDelims(boolean z) {
        this.includeDelims = z;
    }

    @Override // org.apache.tools.ant.util.Tokenizer
    public String getToken(Reader reader) throws IOException {
        int i = this.pushed;
        if (i != -2) {
            this.pushed = -2;
        } else {
            i = reader.read();
        }
        if (i == -1) {
            return null;
        }
        this.intraString = "";
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        boolean z = true;
        while (i != -1) {
            char c = (char) i;
            boolean zIsDelim = isDelim(c);
            if (!z) {
                if (zIsDelim) {
                    sb2.append(c);
                    i = reader.read();
                } else {
                    this.pushed = i;
                    break;
                }
            } else {
                if (zIsDelim) {
                    if (this.delimsAreTokens) {
                        if (sb.length() > 0) {
                            this.pushed = i;
                            break;
                        }
                        sb.append(c);
                        break;
                    }
                    sb2.append(c);
                    z = false;
                } else {
                    sb.append(c);
                }
                i = reader.read();
            }
        }
        String string = sb2.toString();
        this.intraString = string;
        if (this.includeDelims) {
            sb.append(string);
        }
        return sb.toString();
    }

    @Override // org.apache.tools.ant.util.Tokenizer
    public String getPostToken() {
        return (this.suppressDelims || this.includeDelims) ? "" : this.intraString;
    }

    private boolean isDelim(char c) {
        char[] cArr = this.delims;
        if (cArr == null) {
            return Character.isWhitespace(c);
        }
        for (char c2 : cArr) {
            if (c2 == c) {
                return true;
            }
        }
        return false;
    }
}
