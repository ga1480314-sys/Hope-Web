package org.apache.tools.ant;

import java.io.PrintStream;

/* JADX INFO: loaded from: classes2.dex */
public interface BuildLogger extends BuildListener {
    default int getMessageOutputLevel() {
        return 2;
    }

    void setEmacsMode(boolean z);

    void setErrorPrintStream(PrintStream printStream);

    void setMessageOutputLevel(int i);

    void setOutputPrintStream(PrintStream printStream);
}
