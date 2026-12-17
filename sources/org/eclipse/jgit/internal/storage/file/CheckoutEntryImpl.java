package org.eclipse.jgit.internal.storage.file;

import org.eclipse.jgit.lib.CheckoutEntry;
import org.eclipse.jgit.lib.ReflogEntry;

/* JADX INFO: loaded from: classes3.dex */
public class CheckoutEntryImpl implements CheckoutEntry {
    static final String CHECKOUT_MOVING_FROM = "checkout: moving from ";
    private String from;
    private String to;

    CheckoutEntryImpl(ReflogEntry reflogEntry) {
        String comment = reflogEntry.getComment();
        int iIndexOf = comment.indexOf(" to ", 22);
        int length = comment.length();
        this.from = comment.substring(22, iIndexOf);
        this.to = comment.substring(iIndexOf + 4, length);
    }

    @Override // org.eclipse.jgit.lib.CheckoutEntry
    public String getFromBranch() {
        return this.from;
    }

    @Override // org.eclipse.jgit.lib.CheckoutEntry
    public String getToBranch() {
        return this.to;
    }
}
