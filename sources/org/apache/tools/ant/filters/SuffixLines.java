package org.apache.tools.ant.filters;

import java.io.IOException;
import java.io.Reader;
import org.apache.tools.ant.taskdefs.Manifest;
import org.apache.tools.ant.types.Parameter;

/* JADX INFO: loaded from: classes2.dex */
public final class SuffixLines extends BaseParamFilterReader implements ChainableReader {
    private static final String SUFFIX_KEY = "suffix";
    private String queuedData;
    private String suffix;

    public SuffixLines() {
        this.suffix = null;
        this.queuedData = null;
    }

    public SuffixLines(Reader reader) {
        super(reader);
        this.suffix = null;
        this.queuedData = null;
    }

    @Override // java.io.FilterReader, java.io.Reader
    public int read() throws IOException {
        if (!getInitialized()) {
            initialize();
            setInitialized(true);
        }
        String str = this.queuedData;
        if (str != null && str.isEmpty()) {
            this.queuedData = null;
        }
        String str2 = this.queuedData;
        if (str2 == null) {
            String line = readLine();
            this.queuedData = line;
            if (line == null) {
                return -1;
            }
            if (this.suffix != null) {
                String str3 = Manifest.EOL;
                if (!line.endsWith(Manifest.EOL)) {
                    str3 = "\n";
                    if (!this.queuedData.endsWith("\n")) {
                        str3 = "";
                    }
                }
                StringBuilder sb = new StringBuilder();
                String str4 = this.queuedData;
                this.queuedData = sb.append(str4.substring(0, str4.length() - str3.length())).append(this.suffix).append(str3).toString();
            }
            return read();
        }
        char cCharAt = str2.charAt(0);
        String strSubstring = this.queuedData.substring(1);
        this.queuedData = strSubstring;
        if (!strSubstring.isEmpty()) {
            return cCharAt;
        }
        this.queuedData = null;
        return cCharAt;
    }

    public void setSuffix(String str) {
        this.suffix = str;
    }

    private String getSuffix() {
        return this.suffix;
    }

    @Override // org.apache.tools.ant.filters.ChainableReader
    public Reader chain(Reader reader) {
        SuffixLines suffixLines = new SuffixLines(reader);
        suffixLines.setSuffix(getSuffix());
        suffixLines.setInitialized(true);
        return suffixLines;
    }

    private void initialize() {
        Parameter[] parameters = getParameters();
        if (parameters != null) {
            for (Parameter parameter : parameters) {
                if (SUFFIX_KEY.equals(parameter.getName())) {
                    this.suffix = parameter.getValue();
                    return;
                }
            }
        }
    }
}
