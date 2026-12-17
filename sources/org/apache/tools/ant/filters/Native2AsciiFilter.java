package org.apache.tools.ant.filters;

import org.apache.tools.ant.util.Native2AsciiUtils;

/* JADX INFO: loaded from: classes2.dex */
public class Native2AsciiFilter extends TokenFilter.ChainableReaderFilter {
    private boolean reverse;

    public void setReverse(boolean z) {
        this.reverse = z;
    }

    @Override // org.apache.tools.ant.filters.TokenFilter.Filter
    public String filter(String str) {
        if (this.reverse) {
            return Native2AsciiUtils.ascii2native(str);
        }
        return Native2AsciiUtils.native2ascii(str);
    }
}
