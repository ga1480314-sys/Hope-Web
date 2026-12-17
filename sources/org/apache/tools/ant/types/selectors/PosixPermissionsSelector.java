package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.attribute.PosixFilePermission;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.Set;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.util.PermissionUtils;

/* JADX INFO: loaded from: classes2.dex */
public class PosixPermissionsSelector implements FileSelector {
    private boolean followSymlinks = true;
    private String permissions;

    public void setPermissions(String str) {
        if (str.length() == 3 && str.matches("^[0-7]+$")) {
            this.permissions = PosixFilePermissions.toString(PermissionUtils.permissionsFromMode(Integer.parseInt(str, 8)));
            return;
        }
        try {
            this.permissions = PosixFilePermissions.toString(PosixFilePermissions.fromString(str));
        } catch (IllegalArgumentException e) {
            throw new BuildException("the permissions attribute " + str + " is invalid", e);
        }
    }

    public void setFollowSymlinks(boolean z) {
        this.followSymlinks = z;
    }

    @Override // org.apache.tools.ant.types.selectors.FileSelector
    public boolean isSelected(File file, String str, File file2) {
        Set<PosixFilePermission> posixFilePermissions;
        if (this.permissions == null) {
            throw new BuildException("the permissions attribute is required");
        }
        try {
            if (this.followSymlinks) {
                posixFilePermissions = Files.getPosixFilePermissions(file2.toPath(), new LinkOption[0]);
            } else {
                posixFilePermissions = Files.getPosixFilePermissions(file2.toPath(), LinkOption.NOFOLLOW_LINKS);
            }
            return PosixFilePermissions.toString(posixFilePermissions).equals(this.permissions);
        } catch (IOException unused) {
            return false;
        }
    }
}
