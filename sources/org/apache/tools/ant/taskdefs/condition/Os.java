package org.apache.tools.ant.taskdefs.condition;

import java.io.File;
import java.util.Locale;
import org.apache.commons.lang3.SystemProperties;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class Os implements Condition {
    private static final String DARWIN = "darwin";
    public static final String FAMILY_9X = "win9x";
    public static final String FAMILY_DOS = "dos";
    public static final String FAMILY_MAC = "mac";
    public static final String FAMILY_NETWARE = "netware";
    public static final String FAMILY_NT = "winnt";
    public static final String FAMILY_OS2 = "os/2";
    public static final String FAMILY_OS400 = "os/400";
    public static final String FAMILY_TANDEM = "tandem";
    public static final String FAMILY_UNIX = "unix";
    public static final String FAMILY_VMS = "openvms";
    public static final String FAMILY_WINDOWS = "windows";
    public static final String FAMILY_ZOS = "z/os";
    private String arch;
    private String family;
    private String name;
    private String version;
    private static final String OS_NAME = System.getProperty(SystemProperties.OS_NAME).toLowerCase(Locale.ENGLISH);
    private static final String OS_ARCH = System.getProperty(SystemProperties.OS_ARCH).toLowerCase(Locale.ENGLISH);
    private static final String OS_VERSION = System.getProperty(SystemProperties.OS_VERSION).toLowerCase(Locale.ENGLISH);
    private static final String PATH_SEP = File.pathSeparator;

    public Os() {
    }

    public Os(String str) {
        setFamily(str);
    }

    public void setFamily(String str) {
        this.family = str.toLowerCase(Locale.ENGLISH);
    }

    public void setName(String str) {
        this.name = str.toLowerCase(Locale.ENGLISH);
    }

    public void setArch(String str) {
        this.arch = str.toLowerCase(Locale.ENGLISH);
    }

    public void setVersion(String str) {
        this.version = str.toLowerCase(Locale.ENGLISH);
    }

    @Override // org.apache.tools.ant.taskdefs.condition.Condition
    public boolean eval() throws BuildException {
        return isOs(this.family, this.name, this.arch, this.version);
    }

    public static boolean isFamily(String str) {
        return isOs(str, null, null, null);
    }

    public static boolean isName(String str) {
        return isOs(null, str, null, null);
    }

    public static boolean isArch(String str) {
        return isOs(null, null, str, null);
    }

    public static boolean isVersion(String str) {
        return isOs(null, null, null, str);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:118:0x018d  */
    /* JADX WARN: Code duplicated, block: B:84:0x011b  */
    public static boolean isOs(String str, String str2, String str3, String str4) {
        boolean zContains;
        boolean z;
        boolean z2;
        if (str != null || str2 != null || str3 != null || str4 != null) {
            if (str == null) {
                zContains = true;
            } else {
                String str5 = OS_NAME;
                zContains = str5.contains(FAMILY_WINDOWS);
                if (zContains) {
                    z = str5.contains("95") || str5.contains("98") || str5.contains("me") || str5.contains("ce");
                    z2 = !z;
                } else {
                    z = false;
                    z2 = false;
                }
                str.hashCode();
                switch (str) {
                    case "openvms":
                        zContains = str5.contains(FAMILY_VMS);
                        break;
                    case "os/400":
                        zContains = str5.contains(FAMILY_OS400);
                        break;
                    case "tandem":
                        zContains = str5.contains("nonstop_kernel");
                        break;
                    case "dos":
                        if (PATH_SEP.equals(";") && !isFamily(FAMILY_NETWARE)) {
                            zContains = true;
                            break;
                        } else {
                            zContains = false;
                            break;
                        }
                        break;
                    case "mac":
                        if (!str5.contains(FAMILY_MAC) && !str5.contains(DARWIN)) {
                            zContains = false;
                            break;
                        } else {
                            zContains = true;
                            break;
                        }
                        break;
                    case "os/2":
                        zContains = str5.contains(FAMILY_OS2);
                        break;
                    case "unix":
                        if (!PATH_SEP.equals(":") || isFamily(FAMILY_VMS) || (isFamily(FAMILY_MAC) && !str5.endsWith("x") && !str5.contains(DARWIN))) {
                            zContains = false;
                            break;
                        } else {
                            zContains = true;
                            break;
                        }
                        break;
                    case "z/os":
                        if (!str5.contains(FAMILY_ZOS) && !str5.contains("os/390")) {
                            zContains = false;
                            break;
                        } else {
                            zContains = true;
                            break;
                        }
                        break;
                    case "win9x":
                        if (!zContains || !z) {
                            zContains = false;
                            break;
                        } else {
                            zContains = true;
                            break;
                        }
                        break;
                    case "winnt":
                        if (!zContains || !z2) {
                            zContains = false;
                            break;
                        } else {
                            zContains = true;
                            break;
                        }
                        break;
                    case "windows":
                        break;
                    case "netware":
                        zContains = str5.contains(FAMILY_NETWARE);
                        break;
                    default:
                        throw new BuildException("Don't know how to detect os family \"" + str + "\"");
                }
            }
            boolean zEquals = str2 != null ? str2.equals(OS_NAME) : true;
            boolean zEquals2 = str3 != null ? str3.equals(OS_ARCH) : true;
            boolean zEquals3 = str4 != null ? str4.equals(OS_VERSION) : true;
            if (zContains && zEquals && zEquals2 && zEquals3) {
                return true;
            }
        }
        return false;
    }
}
