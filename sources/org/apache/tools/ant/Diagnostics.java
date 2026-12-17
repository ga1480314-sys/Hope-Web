package org.apache.tools.ant;

import java.io.File;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintStream;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Calendar;
import java.util.Objects;
import java.util.Properties;
import java.util.TimeZone;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Stream;
import javax.xml.parsers.SAXParser;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import kotlin.text.Typography;
import org.apache.commons.lang3.ClassUtils;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.launch.Launcher;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JAXPUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.apache.tools.ant.util.ProxySetup;
import org.apache.tools.ant.util.java15.ProxyDiagnostics;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public final class Diagnostics {
    private static final int BIG_DRIFT_LIMIT = 10000;
    protected static final String ERROR_PROPERTY_ACCESS_BLOCKED = "Access to this property blocked by a security manager";
    private static final int KILOBYTE = 1024;
    private static final int MINUTES_PER_HOUR = 60;
    private static final int SECONDS_PER_MILLISECOND = 1000;
    private static final int SECONDS_PER_MINUTE = 60;
    private static final int TEST_FILE_SIZE = 32;

    private static void ignoreThrowable(Throwable th) {
    }

    @Deprecated
    public static boolean isOptionalAvailable() {
        return true;
    }

    @Deprecated
    public static void validateVersion() throws BuildException {
    }

    private Diagnostics() {
    }

    public static File[] listLibraries() {
        String property = System.getProperty("ant.home");
        if (property == null) {
            return null;
        }
        return listJarFiles(new File(property, Launcher.ANT_PRIVATELIB));
    }

    private static File[] listJarFiles(File file) {
        return file.listFiles(new FilenameFilter() { // from class: org.apache.tools.ant.Diagnostics$$ExternalSyntheticLambda0
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str) {
                return str.endsWith(".jar");
            }
        });
    }

    public static void main(String[] strArr) {
        doReport(System.out);
    }

    private static String getImplementationVersion(Class<?> cls) {
        return cls.getPackage().getImplementationVersion();
    }

    private static URL getClassLocation(Class<?> cls) {
        if (cls.getProtectionDomain().getCodeSource() == null) {
            return null;
        }
        return cls.getProtectionDomain().getCodeSource().getLocation();
    }

    private static String getXMLParserName() {
        SAXParser sAXParser = getSAXParser();
        return sAXParser == null ? "Could not create an XML Parser" : sAXParser.getClass().getName();
    }

    private static String getXSLTProcessorName() {
        Transformer xSLTProcessor = getXSLTProcessor();
        return xSLTProcessor == null ? "Could not create an XSLT Processor" : xSLTProcessor.getClass().getName();
    }

    private static SAXParser getSAXParser() {
        try {
            try {
                return SAXParserFactory.newInstance().newSAXParser();
            } catch (Exception e) {
                ignoreThrowable(e);
                return null;
            }
        } catch (Exception e2) {
            ignoreThrowable(e2);
            return null;
        }
    }

    private static Transformer getXSLTProcessor() {
        TransformerFactory transformerFactoryNewInstance = TransformerFactory.newInstance();
        if (transformerFactoryNewInstance == null) {
            return null;
        }
        try {
            return transformerFactoryNewInstance.newTransformer();
        } catch (Exception e) {
            ignoreThrowable(e);
            return null;
        }
    }

    private static String getXMLParserLocation() {
        URL classLocation;
        SAXParser sAXParser = getSAXParser();
        if (sAXParser == null || (classLocation = getClassLocation(sAXParser.getClass())) == null) {
            return null;
        }
        return classLocation.toString();
    }

    private static String getNamespaceParserName() {
        try {
            return JAXPUtils.getNamespaceXMLReader().getClass().getName();
        } catch (BuildException e) {
            ignoreThrowable(e);
            return null;
        }
    }

    private static String getNamespaceParserLocation() {
        try {
            URL classLocation = getClassLocation(JAXPUtils.getNamespaceXMLReader().getClass());
            if (classLocation != null) {
                return classLocation.toString();
            }
            return null;
        } catch (BuildException e) {
            ignoreThrowable(e);
            return null;
        }
    }

    private static String getXSLTProcessorLocation() {
        URL classLocation;
        Transformer xSLTProcessor = getXSLTProcessor();
        if (xSLTProcessor == null || (classLocation = getClassLocation(xSLTProcessor.getClass())) == null) {
            return null;
        }
        return classLocation.toString();
    }

    public static void doReport(PrintStream printStream) {
        doReport(printStream, 2);
    }

    public static void doReport(PrintStream printStream, int i) {
        printStream.println("------- Ant diagnostics report -------");
        printStream.println(Main.getAntVersion());
        header(printStream, "Implementation Version");
        printStream.println("core tasks     : " + getImplementationVersion(Main.class) + " in " + getClassLocation(Main.class));
        header(printStream, "ANT PROPERTIES");
        doReportAntProperties(printStream);
        header(printStream, "ANT_HOME/lib jar listing");
        doReportAntHomeLibraries(printStream);
        header(printStream, "USER_HOME/.ant/lib jar listing");
        doReportUserHomeLibraries(printStream);
        header(printStream, "Tasks availability");
        doReportTasksAvailability(printStream);
        header(printStream, "org.apache.env.Which diagnostics");
        doReportWhich(printStream);
        header(printStream, "XML Parser information");
        doReportParserInfo(printStream);
        header(printStream, "XSLT Processor information");
        doReportXSLTProcessorInfo(printStream);
        header(printStream, "System properties");
        doReportSystemProperties(printStream);
        header(printStream, "Temp dir");
        doReportTempDir(printStream);
        header(printStream, "Locale information");
        doReportLocale(printStream);
        header(printStream, "Proxy information");
        doReportProxy(printStream);
        printStream.println();
    }

    private static void header(PrintStream printStream, String str) {
        printStream.println();
        printStream.println("-------------------------------------------");
        printStream.print(StringUtils.SPACE);
        printStream.println(str);
        printStream.println("-------------------------------------------");
    }

    private static void doReportSystemProperties(final PrintStream printStream) {
        try {
            Stream<R> map = System.getProperties().stringPropertyNames().stream().map(new Function() { // from class: org.apache.tools.ant.Diagnostics$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return Diagnostics.lambda$doReportSystemProperties$1((String) obj);
                }
            });
            Objects.requireNonNull(printStream);
            map.forEach(new Consumer() { // from class: org.apache.tools.ant.Diagnostics$$ExternalSyntheticLambda2
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    printStream.println((String) obj);
                }
            });
        } catch (SecurityException e) {
            ignoreThrowable(e);
            printStream.println("Access to System.getProperties() blocked by a security manager");
        }
    }

    static /* synthetic */ String lambda$doReportSystemProperties$1(String str) {
        return str + " : " + getProperty(str);
    }

    private static String getProperty(String str) {
        try {
            return System.getProperty(str);
        } catch (SecurityException unused) {
            return ERROR_PROPERTY_ACCESS_BLOCKED;
        }
    }

    private static void doReportAntProperties(PrintStream printStream) {
        Project project = new Project();
        project.initProperties();
        printStream.println("ant.version: " + project.getProperty(MagicNames.ANT_VERSION));
        printStream.println("ant.java.version: " + project.getProperty(MagicNames.ANT_JAVA_VERSION));
        printStream.println("Is this the Apache Harmony VM? ".concat(JavaEnvUtils.isApacheHarmony() ? "yes" : "no"));
        printStream.println("Is this the Kaffe VM? ".concat(JavaEnvUtils.isKaffe() ? "yes" : "no"));
        printStream.println("Is this gij/gcj? ".concat(JavaEnvUtils.isGij() ? "yes" : "no"));
        printStream.println("ant.core.lib: " + project.getProperty(MagicNames.ANT_LIB));
        printStream.println("ant.home: " + project.getProperty("ant.home"));
    }

    private static void doReportAntHomeLibraries(PrintStream printStream) {
        printStream.println("ant.home: " + System.getProperty("ant.home"));
        printLibraries(listLibraries(), printStream);
    }

    private static void doReportUserHomeLibraries(PrintStream printStream) {
        String property = System.getProperty("user.home");
        printStream.println("user.home: " + property);
        printLibraries(listJarFiles(new File(property, Launcher.USER_LIBDIR)), printStream);
    }

    private static void printLibraries(File[] fileArr, PrintStream printStream) {
        if (fileArr == null) {
            printStream.println("No such directory.");
            return;
        }
        for (File file : fileArr) {
            printStream.println(file.getName() + " (" + file.length() + " bytes)");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.reflect.InvocationTargetException] */
    /* JADX WARN: Type inference failed for: r0v3, types: [java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r0v4, types: [java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r0v5 */
    private static void doReportWhich(PrintStream printStream) {
        ?? e = 0;
        e = 0;
        try {
            Class.forName("org.apache.env.Which").getMethod("main", String[].class).invoke(null, new String[0]);
        } catch (ClassNotFoundException unused) {
            printStream.println("Not available.");
            printStream.println("Download it at https://xml.apache.org/commons/");
        } catch (InvocationTargetException e2) {
            e = e2;
            if (e.getTargetException() != null) {
                e = e.getTargetException();
            }
        } catch (Throwable th) {
            e = th;
        }
        if (e != 0) {
            printStream.println("Error while running org.apache.env.Which");
            e.printStackTrace(printStream);
        }
    }

    private static void doReportTasksAvailability(PrintStream printStream) {
        InputStream resourceAsStream = Main.class.getResourceAsStream(MagicNames.TASKDEF_PROPERTIES_RESOURCE);
        if (resourceAsStream == null) {
            printStream.println("None available");
            return;
        }
        Properties properties = new Properties();
        try {
            properties.load(resourceAsStream);
            for (String str : properties.stringPropertyNames()) {
                try {
                    try {
                        Class.forName(properties.getProperty(str));
                        properties.remove(str);
                    } catch (LinkageError unused) {
                        printStream.println(str + " : Initialization error");
                    }
                } catch (ClassNotFoundException unused2) {
                    printStream.println(str + " : Not Available (the implementation class is not present)");
                } catch (NoClassDefFoundError e) {
                    printStream.println(str + " : Missing dependency " + e.getMessage().replace(FastIgnoreRule.PATH_SEPARATOR, ClassUtils.PACKAGE_SEPARATOR_CHAR));
                }
            }
            if (properties.size() == 0) {
                printStream.println("All defined tasks are available");
            } else {
                printStream.println("A task being missing/unavailable should only matter if you are trying to use it");
            }
        } catch (IOException e2) {
            printStream.println(e2.getMessage());
        }
    }

    private static void doReportParserInfo(PrintStream printStream) {
        printParserInfo(printStream, "XML Parser", getXMLParserName(), getXMLParserLocation());
        printParserInfo(printStream, "Namespace-aware parser", getNamespaceParserName(), getNamespaceParserLocation());
    }

    private static void doReportXSLTProcessorInfo(PrintStream printStream) {
        printParserInfo(printStream, "XSLT Processor", getXSLTProcessorName(), getXSLTProcessorLocation());
    }

    private static void printParserInfo(PrintStream printStream, String str, String str2, String str3) {
        if (str2 == null) {
            str2 = "unknown";
        }
        if (str3 == null) {
            str3 = "unknown";
        }
        printStream.println(str + " : " + str2);
        printStream.println(str + " Location: " + str3);
    }

    /* JADX WARN: Code duplicated, block: B:80:0x0190  */
    /* JADX WARN: Not initialized variable reg: 5, insn: 0x0139: MOVE (r1 I:??[OBJECT, ARRAY]) = (r5 I:??[OBJECT, ARRAY]), block:B:65:0x0138 */
    private static void doReportTempDir(PrintStream printStream) throws Throwable {
        File file;
        InputStream inputStream;
        File fileCreateTempFile;
        InputStream inputStreamNewInputStream;
        OutputStream outputStreamNewOutputStream;
        InputStream inputStream2;
        String property = System.getProperty("java.io.tmpdir");
        if (property == null) {
            printStream.println("Warning: java.io.tmpdir is undefined");
            return;
        }
        printStream.println("Temp dir is " + property);
        File file2 = new File(property);
        if (!file2.exists()) {
            printStream.println("Warning, java.io.tmpdir directory does not exist: " + property);
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        OutputStream outputStream = null;
        outputStream = null;
        outputStream = null;
        outputStream = null;
        outputStream = null;
        File file3 = null;
        OutputStream outputStream2 = null;
        try {
            try {
                fileCreateTempFile = File.createTempFile("diag", "txt", file2);
                try {
                    outputStreamNewOutputStream = Files.newOutputStream(fileCreateTempFile.toPath(), new OpenOption[0]);
                    try {
                        byte[] bArr = new byte[1024];
                        for (int i = 0; i < 32; i++) {
                            outputStreamNewOutputStream.write(bArr);
                        }
                        outputStreamNewOutputStream.close();
                        Thread.sleep(1000L);
                        inputStreamNewInputStream = Files.newInputStream(fileCreateTempFile.toPath(), new OpenOption[0]);
                        int i2 = 0;
                        while (true) {
                            try {
                                int i3 = inputStreamNewInputStream.read(bArr, 0, 1024);
                                if (i3 <= 0) {
                                    break;
                                } else {
                                    i2 += i3;
                                }
                            } catch (IOException e) {
                                e = e;
                                file3 = fileCreateTempFile;
                                inputStream = inputStreamNewInputStream;
                                outputStreamNewOutputStream = null;
                                try {
                                    ignoreThrowable(e);
                                    printStream.println("Failed to create a temporary file in the temp dir " + property);
                                    printStream.println("File  " + file3 + " could not be created/written to");
                                    FileUtils.close(outputStreamNewOutputStream);
                                    FileUtils.close(inputStream);
                                    if (file3 == null || !file3.exists()) {
                                        return;
                                    }
                                    file3.delete();
                                    return;
                                } catch (Throwable th) {
                                    th = th;
                                    file = file3;
                                    outputStream = outputStreamNewOutputStream;
                                    FileUtils.close(outputStream);
                                    FileUtils.close(inputStream);
                                    if (file != null && file.exists()) {
                                        file.delete();
                                    }
                                    throw th;
                                }
                            } catch (InterruptedException e2) {
                                e = e2;
                                ignoreThrowable(e);
                                printStream.println("Failed to check whether tempdir is writable");
                                FileUtils.close(outputStream2);
                                FileUtils.close(inputStreamNewInputStream);
                                if (fileCreateTempFile == null || !fileCreateTempFile.exists()) {
                                    return;
                                }
                            }
                        }
                        inputStreamNewInputStream.close();
                        long jLastModified = fileCreateTempFile.lastModified() - jCurrentTimeMillis;
                        fileCreateTempFile.delete();
                        printStream.print("Temp dir is writeable");
                        if (i2 != 32768) {
                            printStream.println(", but seems to be full.  Wrote 32768but could only read " + i2 + " bytes.");
                        } else {
                            printStream.println();
                        }
                        printStream.println("Temp dir alignment with system clock is " + jLastModified + " ms");
                        if (Math.abs(jLastModified) > 10000) {
                            printStream.println("Warning: big clock drift -maybe a network filesystem");
                        }
                        FileUtils.close((OutputStream) null);
                        FileUtils.close((InputStream) null);
                        if (fileCreateTempFile == null || !fileCreateTempFile.exists()) {
                            return;
                        }
                    } catch (IOException e3) {
                        e = e3;
                        file3 = fileCreateTempFile;
                        inputStream = null;
                    } catch (InterruptedException e4) {
                        e = e4;
                        inputStreamNewInputStream = null;
                        outputStream2 = outputStreamNewOutputStream;
                    } catch (Throwable th2) {
                        th = th2;
                        file = fileCreateTempFile;
                        inputStream = null;
                        outputStream = outputStreamNewOutputStream;
                        FileUtils.close(outputStream);
                        FileUtils.close(inputStream);
                        if (file != null) {
                            file.delete();
                        }
                        throw th;
                    }
                } catch (IOException e5) {
                    e = e5;
                    outputStreamNewOutputStream = null;
                    file3 = fileCreateTempFile;
                    inputStream = null;
                } catch (InterruptedException e6) {
                    e = e6;
                    inputStreamNewInputStream = null;
                } catch (Throwable th3) {
                    th = th3;
                    file = fileCreateTempFile;
                    inputStream = null;
                    FileUtils.close(outputStream);
                    FileUtils.close(inputStream);
                    if (file != null) {
                        file.delete();
                    }
                    throw th;
                }
            } catch (Throwable th4) {
                th = th4;
                file = file2;
                inputStream = inputStream2;
            }
        } catch (IOException e7) {
            e = e7;
            inputStream = null;
            outputStreamNewOutputStream = null;
        } catch (InterruptedException e8) {
            e = e8;
            fileCreateTempFile = null;
            inputStreamNewInputStream = null;
        } catch (Throwable th5) {
            th = th5;
            file = null;
            inputStream = null;
        }
        fileCreateTempFile.delete();
    }

    private static void doReportLocale(PrintStream printStream) {
        Calendar calendar = Calendar.getInstance();
        TimeZone timeZone = calendar.getTimeZone();
        printStream.println("Timezone " + timeZone.getDisplayName() + " offset=" + timeZone.getOffset(calendar.get(0), calendar.get(1), calendar.get(2), calendar.get(5), calendar.get(7), (((((calendar.get(11) * 60) + calendar.get(12)) * 60) + calendar.get(13)) * 1000) + calendar.get(14)));
    }

    private static void printProperty(PrintStream printStream, String str) {
        String property = getProperty(str);
        if (property != null) {
            printStream.print(str);
            printStream.print(" = ");
            printStream.print(Typography.quote);
            printStream.print(property);
            printStream.println(Typography.quote);
        }
    }

    private static void doReportProxy(PrintStream printStream) {
        printProperty(printStream, ProxySetup.HTTP_PROXY_HOST);
        printProperty(printStream, ProxySetup.HTTP_PROXY_PORT);
        printProperty(printStream, ProxySetup.HTTP_PROXY_USERNAME);
        printProperty(printStream, ProxySetup.HTTP_PROXY_PASSWORD);
        printProperty(printStream, ProxySetup.HTTP_NON_PROXY_HOSTS);
        printProperty(printStream, ProxySetup.HTTPS_PROXY_HOST);
        printProperty(printStream, ProxySetup.HTTPS_PROXY_PORT);
        printProperty(printStream, ProxySetup.HTTPS_NON_PROXY_HOSTS);
        printProperty(printStream, ProxySetup.FTP_PROXY_HOST);
        printProperty(printStream, ProxySetup.FTP_PROXY_PORT);
        printProperty(printStream, ProxySetup.FTP_NON_PROXY_HOSTS);
        printProperty(printStream, ProxySetup.SOCKS_PROXY_HOST);
        printProperty(printStream, ProxySetup.SOCKS_PROXY_PORT);
        printProperty(printStream, ProxySetup.SOCKS_PROXY_USERNAME);
        printProperty(printStream, ProxySetup.SOCKS_PROXY_PASSWORD);
        printProperty(printStream, ProxySetup.USE_SYSTEM_PROXIES);
        ProxyDiagnostics proxyDiagnostics = new ProxyDiagnostics();
        printStream.println("Java1.5+ proxy settings:");
        printStream.println(proxyDiagnostics.toString());
    }
}
