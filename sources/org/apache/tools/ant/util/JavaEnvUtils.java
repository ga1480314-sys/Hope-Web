package org.apache.tools.ant.util;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Vector;
import org.apache.commons.lang3.SystemProperties;
import org.apache.tools.ant.taskdefs.condition.Os;

/* JADX INFO: loaded from: classes2.dex */
public final class JavaEnvUtils {
    public static final String JAVA_10 = "10";
    public static final String JAVA_11 = "11";
    public static final String JAVA_12 = "12";
    public static final String JAVA_1_0 = "1.0";
    public static final String JAVA_1_1 = "1.1";
    public static final String JAVA_1_2 = "1.2";
    public static final String JAVA_1_3 = "1.3";
    public static final String JAVA_1_4 = "1.4";
    public static final String JAVA_1_5 = "1.5";
    public static final String JAVA_1_6 = "1.6";
    public static final String JAVA_1_7 = "1.7";
    public static final String JAVA_1_8 = "1.8";

    @Deprecated
    public static final String JAVA_1_9 = "1.9";
    public static final String JAVA_9 = "9";
    public static final int VERSION_10 = 100;
    public static final int VERSION_11 = 110;
    public static final int VERSION_12 = 120;
    public static final int VERSION_1_0 = 10;
    public static final int VERSION_1_1 = 11;
    public static final int VERSION_1_2 = 12;
    public static final int VERSION_1_3 = 13;
    public static final int VERSION_1_4 = 14;
    public static final int VERSION_1_5 = 15;
    public static final int VERSION_1_6 = 16;
    public static final int VERSION_1_7 = 17;
    public static final int VERSION_1_8 = 18;

    @Deprecated
    public static final int VERSION_1_9 = 19;
    public static final int VERSION_9 = 90;
    private static boolean classpathDetected;
    private static boolean gijDetected;
    private static boolean harmonyDetected;
    private static String javaVersion;
    private static int javaVersionNumber;
    private static Vector<String> jrePackages;
    private static boolean kaffeDetected;
    private static final DeweyDecimal parsedJavaVersion;
    private static final boolean IS_DOS = Os.isFamily(Os.FAMILY_DOS);
    private static final boolean IS_NETWARE = Os.isName(Os.FAMILY_NETWARE);
    private static final boolean IS_AIX = Os.isName("aix");
    private static final String JAVA_HOME = System.getProperty("java.home");
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();

    static {
        try {
            javaVersion = JAVA_1_8;
            javaVersionNumber = 18;
            Class.forName("java.lang.module.ModuleDescriptor");
            DeweyDecimal deweyDecimal = new DeweyDecimal(System.getProperty(SystemProperties.JAVA_SPECIFICATION_VERSION));
            javaVersionNumber = deweyDecimal.get(0) * 10;
            if (deweyDecimal.getSize() > 1) {
                javaVersionNumber += deweyDecimal.get(1);
            }
            javaVersion = deweyDecimal.toString();
        } catch (Throwable unused) {
        }
        parsedJavaVersion = new DeweyDecimal(javaVersion);
        kaffeDetected = false;
        try {
            Class.forName("kaffe.util.NotImplemented");
            kaffeDetected = true;
        } catch (Throwable unused2) {
        }
        classpathDetected = false;
        try {
            Class.forName("gnu.classpath.Configuration");
            classpathDetected = true;
        } catch (Throwable unused3) {
        }
        gijDetected = false;
        try {
            Class.forName("gnu.gcj.Core");
            gijDetected = true;
        } catch (Throwable unused4) {
        }
        harmonyDetected = false;
        try {
            Class.forName("org.apache.harmony.luni.util.Base64");
            harmonyDetected = true;
        } catch (Throwable unused5) {
        }
    }

    private JavaEnvUtils() {
    }

    public static String getJavaVersion() {
        return javaVersion;
    }

    @Deprecated
    public static int getJavaVersionNumber() {
        return javaVersionNumber;
    }

    public static DeweyDecimal getParsedJavaVersion() {
        return parsedJavaVersion;
    }

    public static boolean isJavaVersion(String str) {
        return javaVersion.equals(str) || (javaVersion.equals(JAVA_9) && JAVA_1_9.equals(str));
    }

    public static boolean isAtLeastJavaVersion(String str) {
        return parsedJavaVersion.compareTo(new DeweyDecimal(str)) >= 0;
    }

    public static boolean isKaffe() {
        return kaffeDetected;
    }

    public static boolean isClasspathBased() {
        return classpathDetected;
    }

    public static boolean isGij() {
        return gijDetected;
    }

    public static boolean isApacheHarmony() {
        return harmonyDetected;
    }

    public static String getJreExecutable(String str) {
        if (IS_NETWARE) {
            return str;
        }
        File fileFindInDir = IS_AIX ? findInDir(JAVA_HOME + "/sh", str) : null;
        if (fileFindInDir == null) {
            fileFindInDir = findInDir(JAVA_HOME + "/bin", str);
        }
        if (fileFindInDir != null) {
            return fileFindInDir.getAbsolutePath();
        }
        return addExtension(str);
    }

    public static String getJdkExecutable(String str) {
        if (IS_NETWARE) {
            return str;
        }
        File fileFindInDir = IS_AIX ? findInDir(JAVA_HOME + "/../sh", str) : null;
        if (fileFindInDir == null) {
            fileFindInDir = findInDir(JAVA_HOME + "/../bin", str);
        }
        if (fileFindInDir != null) {
            return fileFindInDir.getAbsolutePath();
        }
        return getJreExecutable(str);
    }

    private static String addExtension(String str) {
        return str + (IS_DOS ? ".exe" : "");
    }

    private static File findInDir(String str, String str2) {
        File fileNormalize = FILE_UTILS.normalize(str);
        if (!fileNormalize.exists()) {
            return null;
        }
        File file = new File(fileNormalize, addExtension(str2));
        if (file.exists()) {
            return file;
        }
        return null;
    }

    private static void buildJrePackages() {
        Vector<String> vector = new Vector<>();
        jrePackages = vector;
        vector.addElement("sun");
        jrePackages.addElement("java");
        jrePackages.addElement("javax");
        jrePackages.addElement("com.sun.java");
        jrePackages.addElement("com.sun.image");
        jrePackages.addElement("org.omg");
        jrePackages.addElement("com.sun.corba");
        jrePackages.addElement("com.sun.jndi");
        jrePackages.addElement("com.sun.media");
        jrePackages.addElement("com.sun.naming");
        jrePackages.addElement("com.sun.org.omg");
        jrePackages.addElement("com.sun.rmi");
        jrePackages.addElement("sunw.io");
        jrePackages.addElement("sunw.util");
        jrePackages.addElement("org.ietf.jgss");
        jrePackages.addElement("org.w3c.dom");
        jrePackages.addElement("org.xml.sax");
        jrePackages.addElement("com.sun.org.apache");
        jrePackages.addElement("jdk");
    }

    public static Vector<String> getJrePackageTestCases() {
        Vector<String> vector = new Vector<>();
        vector.addElement("java.lang.Object");
        vector.addElement("sun.reflect.SerializationConstructorAccessorImpl");
        vector.addElement("sun.net.www.http.HttpClient");
        vector.addElement("sun.audio.AudioPlayer");
        vector.addElement("javax.accessibility.Accessible");
        vector.addElement("sun.misc.BASE64Encoder");
        vector.addElement("com.sun.image.codec.jpeg.JPEGCodec");
        vector.addElement("org.omg.CORBA.Any");
        vector.addElement("com.sun.corba.se.internal.corba.AnyImpl");
        vector.addElement("com.sun.jndi.ldap.LdapURL");
        vector.addElement("com.sun.media.sound.Printer");
        vector.addElement("com.sun.naming.internal.VersionHelper");
        vector.addElement("com.sun.org.omg.CORBA.Initializer");
        vector.addElement("sunw.io.Serializable");
        vector.addElement("sunw.util.EventListener");
        vector.addElement("sun.audio.AudioPlayer");
        vector.addElement("org.ietf.jgss.Oid");
        vector.addElement("org.w3c.dom.Attr");
        vector.addElement("org.xml.sax.XMLReader");
        vector.addElement("com.sun.org.apache.xerces.internal.jaxp.datatype.DatatypeFactoryImpl");
        vector.addElement("jdk.net.Sockets");
        return vector;
    }

    public static Vector<String> getJrePackages() {
        if (jrePackages == null) {
            buildJrePackages();
        }
        return jrePackages;
    }

    public static File createVmsJavaOptionFile(String[] strArr) throws IOException {
        File fileCreateTempFile = FILE_UTILS.createTempFile(null, "ANT", ".JAVA_OPTS", null, false, true);
        BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(fileCreateTempFile));
        try {
            for (String str : strArr) {
                bufferedWriter.write(str);
                bufferedWriter.newLine();
            }
            bufferedWriter.close();
            return fileCreateTempFile;
        } catch (Throwable th) {
            try {
                bufferedWriter.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static String getJavaHome() {
        return JAVA_HOME;
    }
}
