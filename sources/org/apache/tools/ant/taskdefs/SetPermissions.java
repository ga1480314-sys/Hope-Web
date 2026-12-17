package org.apache.tools.ant.taskdefs;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.attribute.DosFileAttributeView;
import java.nio.file.attribute.PosixFilePermission;
import java.util.Arrays;
import java.util.EnumSet;
import java.util.Objects;
import java.util.Set;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.Resources;
import org.apache.tools.ant.util.PermissionUtils;
import org.apache.tools.ant.util.StringUtils;

/* JADX INFO: loaded from: classes2.dex */
public class SetPermissions extends Task {
    private final Set<PosixFilePermission> permissions = EnumSet.noneOf(PosixFilePermission.class);
    private Resources resources = null;
    private boolean failonerror = true;
    private NonPosixMode nonPosixMode = NonPosixMode.fail;

    public enum NonPosixMode {
        fail,
        pass,
        tryDosOrFail,
        tryDosOrPass
    }

    public void setPermissions(String str) {
        if (str != null) {
            Stream map = Arrays.stream(str.split(",")).map(new Function() { // from class: org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((String) obj).trim();
                }
            }).filter(new Predicate() { // from class: org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda2
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return SetPermissions.lambda$setPermissions$0((String) obj);
                }
            }).map(new Function() { // from class: org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda3
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return SetPermissions.lambda$setPermissions$1((String) obj);
                }
            });
            final Set<PosixFilePermission> set = this.permissions;
            Objects.requireNonNull(set);
            map.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda4
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    set.add((PosixFilePermission) obj);
                }
            });
        }
    }

    static /* synthetic */ boolean lambda$setPermissions$0(String str) {
        return !str.isEmpty();
    }

    static /* synthetic */ PosixFilePermission lambda$setPermissions$1(String str) {
        return (PosixFilePermission) Enum.valueOf(PosixFilePermission.class, str);
    }

    public void setMode(String str) {
        this.permissions.addAll(PermissionUtils.permissionsFromMode(Integer.parseInt(str, 8)));
    }

    public void setFailOnError(boolean z) {
        this.failonerror = z;
    }

    public void setNonPosixMode(NonPosixMode nonPosixMode) {
        this.nonPosixMode = nonPosixMode;
    }

    public void add(ResourceCollection resourceCollection) {
        if (this.resources == null) {
            this.resources = new Resources();
        }
        this.resources.add(resourceCollection);
    }

    @Override // org.apache.tools.ant.Task
    public void execute() {
        Object obj;
        Resources resources = this.resources;
        if (resources == null) {
            throw new BuildException("At least one resource-collection is required");
        }
        try {
            try {
                obj = null;
                for (Resource resource : resources) {
                    try {
                        try {
                            try {
                                PermissionUtils.setPermissions(resource, this.permissions, new Consumer() { // from class: org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda0
                                    @Override // java.util.function.Consumer
                                    public final void accept(Object obj2) {
                                        this.f$0.posixPermissionsNotSupported((Path) obj2);
                                    }
                                });
                            } catch (SecurityException unused) {
                                obj = resource;
                                maybeThrowException(null, "the SecurityManager denies role accessUserInformation or write access for SecurityManager.checkWrite for resource '%s'", obj);
                                return;
                            }
                        } catch (IOException e) {
                            maybeThrowException(e, "Failed to set permissions on '%s' due to %s", resource, e.getMessage());
                        }
                        obj = resource;
                    } catch (SecurityException unused2) {
                    }
                }
            } catch (SecurityException unused3) {
                obj = null;
            }
        } catch (ClassCastException unused4) {
            maybeThrowException(null, "some specified permissions are not of type PosixFilePermission: %s", StringUtils.join(this.permissions, ", "));
        } catch (BuildException e2) {
            maybeThrowException(e2, e2.getMessage(), new Object[0]);
        }
    }

    private void maybeThrowException(Exception exc, String str, Object... objArr) {
        String str2 = String.format(str, objArr);
        if (this.failonerror) {
            if (exc instanceof BuildException) {
                throw ((BuildException) exc);
            }
            throw new BuildException(str2, exc);
        }
        log("Warning: " + str2, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void posixPermissionsNotSupported(Path path) {
        String str = String.format("the associated path '%s' does not support the PosixFileAttributeView", path);
        int i = AnonymousClass1.$SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode[this.nonPosixMode.ordinal()];
        if (i == 1) {
            throw new BuildException(str);
        }
        if (i == 2) {
            log("Warning: " + str, 0);
        } else if (i == 3) {
            tryDos(path, true);
        } else {
            if (i != 4) {
                return;
            }
            tryDos(path, false);
        }
    }

    /* JADX INFO: renamed from: org.apache.tools.ant.taskdefs.SetPermissions$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode;

        static {
            int[] iArr = new int[NonPosixMode.values().length];
            $SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode = iArr;
            try {
                iArr[NonPosixMode.fail.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode[NonPosixMode.pass.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode[NonPosixMode.tryDosOrFail.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode[NonPosixMode.tryDosOrPass.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private void tryDos(Path path, boolean z) {
        log("Falling back to DosFileAttributeView", 4);
        boolean z2 = !isWritable();
        DosFileAttributeView dosFileAttributeView = (DosFileAttributeView) Files.getFileAttributeView(path, DosFileAttributeView.class, new LinkOption[0]);
        if (dosFileAttributeView != null) {
            try {
                dosFileAttributeView.setReadOnly(z2);
                return;
            } catch (IOException e) {
                maybeThrowException(e, "Failed to set permissions on '%s' due to %s", path, e.getMessage());
                return;
            } catch (SecurityException unused) {
                maybeThrowException(null, "the SecurityManager denies role accessUserInformation or write access for SecurityManager.checkWrite for resource '%s'", path);
                return;
            }
        }
        String str = String.format("the associated path '%s' does not support the DosFileAttributeView", path);
        if (z) {
            throw new BuildException(str);
        }
        log("Warning: " + str, 0);
    }

    private boolean isWritable() {
        return this.permissions.contains(PosixFilePermission.OWNER_WRITE) || this.permissions.contains(PosixFilePermission.GROUP_WRITE) || this.permissions.contains(PosixFilePermission.OTHERS_WRITE);
    }
}
