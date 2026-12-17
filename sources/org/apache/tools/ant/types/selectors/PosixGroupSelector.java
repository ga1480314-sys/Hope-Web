package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.attribute.GroupPrincipal;
import java.nio.file.attribute.PosixFileAttributes;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class PosixGroupSelector implements FileSelector {
    private boolean followSymlinks = true;
    private String group;

    public void setGroup(String str) {
        this.group = str;
    }

    public void setFollowSymlinks(boolean z) {
        this.followSymlinks = z;
    }

    @Override // org.apache.tools.ant.types.selectors.FileSelector
    public boolean isSelected(File file, String str, File file2) {
        GroupPrincipal groupPrincipalGroup;
        if (this.group == null) {
            throw new BuildException("the group attribute is required");
        }
        try {
            if (this.followSymlinks) {
                groupPrincipalGroup = ((PosixFileAttributes) Files.readAttributes(file2.toPath(), PosixFileAttributes.class, new LinkOption[0])).group();
            } else {
                groupPrincipalGroup = ((PosixFileAttributes) Files.readAttributes(file2.toPath(), PosixFileAttributes.class, LinkOption.NOFOLLOW_LINKS)).group();
            }
            return groupPrincipalGroup != null && groupPrincipalGroup.getName().equals(this.group);
        } catch (IOException unused) {
            return false;
        }
    }
}
