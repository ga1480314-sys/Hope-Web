package org.apache.commons.lang3;

import com.umeng.analytics.pro.cw;
import org.apache.commons.lang3.math.NumberUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public enum JavaVersion {
    JAVA_0_9(1.5f, "0.9"),
    JAVA_1_1(1.1f, "1.1"),
    JAVA_1_2(1.2f, "1.2"),
    JAVA_1_3(1.3f, "1.3"),
    JAVA_1_4(1.4f, "1.4"),
    JAVA_1_5(1.5f, JavaEnvUtils.JAVA_1_5),
    JAVA_1_6(1.6f, JavaEnvUtils.JAVA_1_6),
    JAVA_1_7(1.7f, JavaEnvUtils.JAVA_1_7),
    JAVA_1_8(1.8f, JavaEnvUtils.JAVA_1_8),
    JAVA_1_9(9.0f, JavaEnvUtils.JAVA_9),
    JAVA_9(9.0f, JavaEnvUtils.JAVA_9),
    JAVA_10(10.0f, JavaEnvUtils.JAVA_10),
    JAVA_11(11.0f, JavaEnvUtils.JAVA_11),
    JAVA_12(12.0f, JavaEnvUtils.JAVA_12),
    JAVA_13(13.0f, "13"),
    JAVA_14(14.0f, "14"),
    JAVA_15(15.0f, "15"),
    JAVA_16(16.0f, "16"),
    JAVA_17(17.0f, "17"),
    JAVA_18(18.0f, "18"),
    JAVA_19(19.0f, "19"),
    JAVA_20(20.0f, "20"),
    JAVA_21(21.0f, "21"),
    JAVA_RECENT(maxVersion(), Float.toString(maxVersion()));

    private final String name;
    private final float value;

    JavaVersion(float f, String str) {
        this.value = f;
        this.name = str;
    }

    public boolean atLeast(JavaVersion javaVersion) {
        return this.value >= javaVersion.value;
    }

    public boolean atMost(JavaVersion javaVersion) {
        return this.value <= javaVersion.value;
    }

    static JavaVersion getJavaVersion(String str) {
        return get(str);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    static JavaVersion get(String str) {
        if (str == null) {
            return null;
        }
        str.hashCode();
        byte b = -1;
        switch (str.hashCode()) {
            case 57:
                if (str.equals(JavaEnvUtils.JAVA_9)) {
                    b = 0;
                }
                break;
            case 1567:
                if (str.equals(JavaEnvUtils.JAVA_10)) {
                    b = 1;
                }
                break;
            case 1568:
                if (str.equals(JavaEnvUtils.JAVA_11)) {
                    b = 2;
                }
                break;
            case 1569:
                if (str.equals(JavaEnvUtils.JAVA_12)) {
                    b = 3;
                }
                break;
            case 1570:
                if (str.equals("13")) {
                    b = 4;
                }
                break;
            case 1571:
                if (str.equals("14")) {
                    b = 5;
                }
                break;
            case 1572:
                if (str.equals("15")) {
                    b = 6;
                }
                break;
            case 1573:
                if (str.equals("16")) {
                    b = 7;
                }
                break;
            case 1574:
                if (str.equals("17")) {
                    b = 8;
                }
                break;
            case 1575:
                if (str.equals("18")) {
                    b = 9;
                }
                break;
            case 1576:
                if (str.equals("19")) {
                    b = 10;
                }
                break;
            case 1598:
                if (str.equals("20")) {
                    b = 11;
                }
                break;
            case 1599:
                if (str.equals("21")) {
                    b = 12;
                }
                break;
            case 47611:
                if (str.equals("0.9")) {
                    b = cw.k;
                }
                break;
            case 48564:
                if (str.equals("1.1")) {
                    b = cw.l;
                }
                break;
            case 48565:
                if (str.equals("1.2")) {
                    b = cw.m;
                }
                break;
            case 48566:
                if (str.equals("1.3")) {
                    b = 16;
                }
                break;
            case 48567:
                if (str.equals("1.4")) {
                    b = 17;
                }
                break;
            case 48568:
                if (str.equals(JavaEnvUtils.JAVA_1_5)) {
                    b = 18;
                }
                break;
            case 48569:
                if (str.equals(JavaEnvUtils.JAVA_1_6)) {
                    b = 19;
                }
                break;
            case 48570:
                if (str.equals(JavaEnvUtils.JAVA_1_7)) {
                    b = 20;
                }
                break;
            case 48571:
                if (str.equals(JavaEnvUtils.JAVA_1_8)) {
                    b = 21;
                }
                break;
        }
        switch (b) {
            case 0:
                return JAVA_9;
            case 1:
                return JAVA_10;
            case 2:
                return JAVA_11;
            case 3:
                return JAVA_12;
            case 4:
                return JAVA_13;
            case 5:
                return JAVA_14;
            case 6:
                return JAVA_15;
            case 7:
                return JAVA_16;
            case 8:
                return JAVA_17;
            case 9:
                return JAVA_18;
            case 10:
                return JAVA_19;
            case 11:
                return JAVA_20;
            case 12:
                return JAVA_21;
            case 13:
                return JAVA_0_9;
            case 14:
                return JAVA_1_1;
            case 15:
                return JAVA_1_2;
            case 16:
                return JAVA_1_3;
            case 17:
                return JAVA_1_4;
            case 18:
                return JAVA_1_5;
            case 19:
                return JAVA_1_6;
            case 20:
                return JAVA_1_7;
            case 21:
                return JAVA_1_8;
            default:
                float floatVersion = toFloatVersion(str);
                if (((double) floatVersion) - 1.0d < 1.0d) {
                    int iMax = Math.max(str.indexOf(46), str.indexOf(44));
                    if (Float.parseFloat(str.substring(iMax + 1, Math.max(str.length(), str.indexOf(44, iMax)))) > 0.9f) {
                        return JAVA_RECENT;
                    }
                } else if (floatVersion > 10.0f) {
                    return JAVA_RECENT;
                }
                return null;
        }
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.name;
    }

    private static float maxVersion() {
        float floatVersion = toFloatVersion(System.getProperty(SystemProperties.JAVA_SPECIFICATION_VERSION, "99.0"));
        if (floatVersion > 0.0f) {
            return floatVersion;
        }
        return 99.0f;
    }

    private static float toFloatVersion(String str) {
        if (!str.contains(BranchConfig.LOCAL_REPOSITORY)) {
            return NumberUtils.toFloat(str, -1.0f);
        }
        String[] strArrSplit = str.split("\\.");
        if (strArrSplit.length >= 2) {
            return NumberUtils.toFloat(strArrSplit[0] + ClassUtils.PACKAGE_SEPARATOR_CHAR + strArrSplit[1], -1.0f);
        }
        return -1.0f;
    }
}
