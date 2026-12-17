package org.apache.tools.ant;

/* JADX INFO: loaded from: classes2.dex */
public class NoBannerLogger extends DefaultLogger {
    protected String targetName;

    @Override // org.apache.tools.ant.DefaultLogger, org.apache.tools.ant.BuildListener
    public synchronized void targetStarted(BuildEvent buildEvent) {
        this.targetName = extractTargetName(buildEvent);
    }

    protected String extractTargetName(BuildEvent buildEvent) {
        return buildEvent.getTarget().getName();
    }

    @Override // org.apache.tools.ant.DefaultLogger, org.apache.tools.ant.BuildListener
    public synchronized void targetFinished(BuildEvent buildEvent) {
        this.targetName = null;
    }

    @Override // org.apache.tools.ant.DefaultLogger, org.apache.tools.ant.BuildListener
    public void messageLogged(BuildEvent buildEvent) {
        if (buildEvent.getPriority() > this.msgOutputLevel || buildEvent.getMessage() == null || buildEvent.getMessage().trim().isEmpty()) {
            return;
        }
        synchronized (this) {
            if (this.targetName != null) {
                this.out.printf("%n%s:%n", this.targetName);
                this.targetName = null;
            }
        }
        super.messageLogged(buildEvent);
    }
}
