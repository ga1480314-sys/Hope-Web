package org.eclipse.jgit.hooks;

import java.io.IOException;
import java.io.PrintStream;
import java.util.Collection;
import org.apache.commons.lang3.StringUtils;
import org.eclipse.jgit.api.errors.AbortedByHookException;
import org.eclipse.jgit.lib.ObjectId;
import org.eclipse.jgit.lib.Repository;
import org.eclipse.jgit.transport.RemoteRefUpdate;

/* JADX INFO: loaded from: classes3.dex */
public class PrePushHook extends GitHook<String> {
    public static final String NAME = "pre-push";
    private String refs;
    private String remoteLocation;
    private String remoteName;

    private boolean canRun() {
        return true;
    }

    @Override // org.eclipse.jgit.hooks.GitHook
    public String getHookName() {
        return NAME;
    }

    protected PrePushHook(Repository repository, PrintStream printStream) {
        super(repository, printStream);
    }

    protected PrePushHook(Repository repository, PrintStream printStream, PrintStream printStream2) {
        super(repository, printStream, printStream2);
    }

    @Override // org.eclipse.jgit.hooks.GitHook
    protected String getStdinArgs() {
        return this.refs;
    }

    @Override // org.eclipse.jgit.hooks.GitHook, java.util.concurrent.Callable
    public String call() throws AbortedByHookException, IOException {
        if (!canRun()) {
            return "";
        }
        doRun();
        return "";
    }

    @Override // org.eclipse.jgit.hooks.GitHook
    protected String[] getParameters() {
        if (this.remoteName == null) {
            this.remoteName = this.remoteLocation;
        }
        return new String[]{this.remoteName, this.remoteLocation};
    }

    public void setRemoteName(String str) {
        this.remoteName = str;
    }

    protected String getRemoteName() {
        return this.remoteName;
    }

    public void setRemoteLocation(String str) {
        this.remoteLocation = str;
    }

    public void setRefs(Collection<RemoteRefUpdate> collection) {
        String name;
        StringBuilder sb = new StringBuilder();
        for (RemoteRefUpdate remoteRefUpdate : collection) {
            sb.append(remoteRefUpdate.getSrcRef());
            sb.append(StringUtils.SPACE);
            sb.append(remoteRefUpdate.getNewObjectId().getName());
            sb.append(StringUtils.SPACE);
            sb.append(remoteRefUpdate.getRemoteName());
            sb.append(StringUtils.SPACE);
            ObjectId expectedOldObjectId = remoteRefUpdate.getExpectedOldObjectId();
            if (expectedOldObjectId == null) {
                name = ObjectId.zeroId().getName();
            } else {
                name = expectedOldObjectId.getName();
            }
            sb.append(name);
            sb.append("\n");
        }
        this.refs = sb.toString();
    }
}
