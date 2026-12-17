package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.attribute.UserPrincipal;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class OwnedBySelector implements FileSelector {
    private boolean followSymlinks = true;
    private String owner;

    public void setOwner(String str) {
        this.owner = str;
    }

    public void setFollowSymlinks(boolean z) {
        this.followSymlinks = z;
    }

    @Override // org.apache.tools.ant.types.selectors.FileSelector
    public boolean isSelected(File file, String str, File file2) {
        if (this.owner == null) {
            throw new BuildException("the owner attribute is required");
        }
        if (file2 == null) {
            return false;
        }
        try {
            UserPrincipal owner = this.followSymlinks ? Files.getOwner(file2.toPath(), new LinkOption[0]) : Files.getOwner(file2.toPath(), LinkOption.NOFOLLOW_LINKS);
            return owner != null && this.owner.equals(owner.getName());
        } catch (IOException | UnsupportedOperationException unused) {
            return false;
        }
    }
}
