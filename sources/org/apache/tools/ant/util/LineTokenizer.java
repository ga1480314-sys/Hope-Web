package org.apache.tools.ant.util;

import java.io.IOException;
import java.io.Reader;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.taskdefs.Manifest;

/* JADX INFO: loaded from: classes2.dex */
public class LineTokenizer extends ProjectComponent implements Tokenizer {
    private static final int NOT_A_CHAR = -2;
    private String lineEnd = "";
    private int pushed = -2;
    private boolean includeDelims = false;

    public void setIncludeDelims(boolean z) {
        this.includeDelims = z;
    }

    @Override // org.apache.tools.ant.util.Tokenizer
    public String getToken(Reader reader) throws IOException {
        int i = this.pushed;
        if (i == -2) {
            i = reader.read();
        } else {
            this.pushed = -2;
        }
        if (i == -1) {
            return null;
        }
        this.lineEnd = "";
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        boolean z2 = false;
        while (true) {
            if (i != -1) {
                if (z2) {
                    if (i == 10) {
                        this.lineEnd = Manifest.EOL;
                        break;
                    }
                    this.pushed = i;
                    this.lineEnd = org.apache.commons.lang3.StringUtils.CR;
                    break;
                }
                if (i == 13) {
                    z2 = true;
                } else if (i == 10) {
                    this.lineEnd = "\n";
                } else {
                    sb.append((char) i);
                }
                i = reader.read();
            }
            z = z2;
            break;
        }
        if (i == -1 && z) {
            this.lineEnd = org.apache.commons.lang3.StringUtils.CR;
        }
        if (this.includeDelims) {
            sb.append(this.lineEnd);
        }
        return sb.toString();
    }

    @Override // org.apache.tools.ant.util.Tokenizer
    public String getPostToken() {
        return this.includeDelims ? "" : this.lineEnd;
    }
}
