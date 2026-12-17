package org.apache.tools.ant.taskdefs;

import org.apache.tools.ant.taskdefs.email.EmailTask;

/* JADX INFO: loaded from: classes2.dex */
public class SendEmail extends EmailTask {
    @Deprecated
    public void setMailport(Integer num) {
        setMailport(num.intValue());
    }
}
