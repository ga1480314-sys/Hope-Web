package org.apache.tools.ant.launch;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes2.dex */
public class Launcher {
    public static final String ANTHOME_PROPERTY = "ant.home";
    public static final String ANTLIBDIR_PROPERTY = "ant.library.dir";
    protected static final int EXIT_CODE_ERROR = 2;
    private static final String JAVA_CLASS_PATH = "java.class.path";
    public static final String MAIN_CLASS = "org.apache.tools.ant.Main";
    public static final String USER_HOMEDIR = "user.home";
    public boolean launchDiag = false;
    public static final String ANT_PRIVATEDIR = ".ant";
    public static final String ANT_PRIVATELIB = "lib";
    public static final String USER_LIBDIR = ANT_PRIVATEDIR + File.separatorChar + ANT_PRIVATELIB;

    public static void main(String[] strArr) {
        int i = 2;
        boolean z = false;
        try {
            Launcher launcher = new Launcher();
            int iRun = launcher.run(strArr);
            z = launcher.launchDiag;
            i = iRun;
        } catch (LaunchException e) {
            System.err.println(e.getMessage());
        } catch (Throwable th) {
            th.printStackTrace(System.err);
        }
        if (i != 0) {
            if (z) {
                System.out.println("Exit code: " + i);
            }
            System.exit(i);
        }
    }

    private Launcher() {
    }

    private void addPath(String str, boolean z, List<URL> list) throws MalformedURLException {
        StringTokenizer stringTokenizer = new StringTokenizer(str, File.pathSeparator);
        while (stringTokenizer.hasMoreElements()) {
            String strNextToken = stringTokenizer.nextToken();
            File file = new File(strNextToken);
            if (!strNextToken.contains("%") || file.exists()) {
                if (z && file.isDirectory()) {
                    for (URL url : Locator.getLocationURLs(file)) {
                        if (this.launchDiag) {
                            System.out.println("adding library JAR: " + url);
                        }
                        list.add(url);
                    }
                }
                URL url2 = new URL(file.toURI().toASCIIString());
                if (this.launchDiag) {
                    System.out.println("adding library URL: " + url2);
                }
                list.add(url2);
            }
        }
    }

    private int run(String[] strArr) throws LaunchException, MalformedURLException {
        Throwable th;
        Class clsAsSubclass;
        String[] strArr2 = strArr;
        String property = System.getProperty("ant.home");
        File classSource = Locator.getClassSource(getClass());
        File parentFile = classSource.getParentFile();
        File file = property != null ? new File(property) : null;
        if (file == null || !file.exists()) {
            file = parentFile.getParentFile();
            setProperty("ant.home", file.getAbsolutePath());
        }
        if (!file.exists()) {
            throw new LaunchException("Ant home is set incorrectly or ant could not be located (estimated value=" + file.getAbsolutePath() + ")");
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        String str = MAIN_CLASS;
        int i = 0;
        boolean z = false;
        boolean z2 = false;
        String str2 = null;
        while (i < strArr2.length) {
            if ("-lib".equals(strArr2[i])) {
                if (i == strArr2.length - 1) {
                    throw new LaunchException("The -lib argument must be followed by a library location");
                }
                i++;
                arrayList.add(strArr2[i]);
            } else if ("-cp".equals(strArr2[i])) {
                if (i == strArr2.length - 1) {
                    throw new LaunchException("The -cp argument must be followed by a classpath expression");
                }
                if (str2 != null) {
                    throw new LaunchException("The -cp argument must not be repeated");
                }
                i++;
                str2 = strArr2[i];
            } else if ("--nouserlib".equals(strArr2[i]) || "-nouserlib".equals(strArr2[i])) {
                z2 = true;
            } else if ("--launchdiag".equals(strArr2[i])) {
                this.launchDiag = true;
            } else if ("--noclasspath".equals(strArr2[i]) || "-noclasspath".equals(strArr2[i])) {
                z = true;
            } else if ("-main".equals(strArr2[i])) {
                if (i == strArr2.length - 1) {
                    throw new LaunchException("The -main argument must be followed by a library location");
                }
                i++;
                str = strArr2[i];
            } else {
                arrayList2.add(strArr2[i]);
            }
            i++;
        }
        logPath("Launcher JAR", classSource);
        logPath("Launcher JAR directory", classSource.getParentFile());
        logPath("java.home", new File(System.getProperty("java.home")));
        if (arrayList2.size() != strArr2.length) {
            strArr2 = (String[]) arrayList2.toArray(new String[0]);
        }
        if (z) {
            str2 = null;
        }
        URL[] libPathURLs = getLibPathURLs(str2, arrayList);
        URL[] systemURLs = getSystemURLs(parentFile);
        URL[] userURLs = z2 ? new URL[0] : getUserURLs();
        File toolsJar = Locator.getToolsJar();
        logPath("tools.jar", toolsJar);
        URL[] jarArray = getJarArray(libPathURLs, userURLs, systemURLs, toolsJar);
        StringBuilder sb = new StringBuilder(System.getProperty("java.class.path"));
        if (sb.charAt(sb.length() - 1) == File.pathSeparatorChar) {
            sb.setLength(sb.length() - 1);
        }
        for (URL url : jarArray) {
            sb.append(File.pathSeparatorChar);
            sb.append(Locator.fromURI(url.toString()));
        }
        setProperty("java.class.path", sb.toString());
        URLClassLoader uRLClassLoader = new URLClassLoader(jarArray, Launcher.class.getClassLoader());
        Thread.currentThread().setContextClassLoader(uRLClassLoader);
        try {
            try {
                clsAsSubclass = uRLClassLoader.loadClass(str).asSubclass(AntMain.class);
                try {
                    ((AntMain) clsAsSubclass.getDeclaredConstructor(new Class[0]).newInstance(new Object[0])).startAnt(strArr2, null, null);
                    th = null;
                } catch (InstantiationException e) {
                    th = e;
                    System.err.println("Incompatible version of " + str + " detected");
                    System.err.println("Location of this class " + Locator.getClassSource(clsAsSubclass));
                }
            } catch (InstantiationException e2) {
                th = e2;
                clsAsSubclass = null;
            }
        } catch (ClassNotFoundException e3) {
            th = e3;
            System.err.println("Failed to locate" + str);
        } catch (Throwable th2) {
            th = th2;
            th.printStackTrace(System.err);
        }
        if (th == null) {
            return 0;
        }
        System.err.println("ant.home: " + file.getAbsolutePath());
        System.err.println("Classpath: " + sb.toString());
        System.err.println("Launcher JAR: " + classSource.getAbsolutePath());
        System.err.println("Launcher Directory: " + parentFile.getAbsolutePath());
        return 2;
    }

    private URL[] getLibPathURLs(String str, List<String> list) throws MalformedURLException {
        ArrayList arrayList = new ArrayList();
        if (str != null) {
            addPath(str, false, arrayList);
        }
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            addPath(it.next(), true, arrayList);
        }
        return (URL[]) arrayList.toArray(new URL[0]);
    }

    private URL[] getSystemURLs(File file) throws MalformedURLException {
        String property = System.getProperty(ANTLIBDIR_PROPERTY);
        File file2 = property != null ? new File(property) : null;
        if (file2 == null || !file2.exists()) {
            setProperty(ANTLIBDIR_PROPERTY, file.getAbsolutePath());
        } else {
            file = file2;
        }
        return Locator.getLocationURLs(file);
    }

    private URL[] getUserURLs() throws MalformedURLException {
        return Locator.getLocationURLs(new File(System.getProperty("user.home"), USER_LIBDIR));
    }

    private URL[] getJarArray(URL[] urlArr, URL[] urlArr2, URL[] urlArr3, File file) throws MalformedURLException {
        int length = urlArr.length + urlArr2.length + urlArr3.length;
        if (file != null) {
            length++;
        }
        URL[] urlArr4 = new URL[length];
        System.arraycopy(urlArr, 0, urlArr4, 0, urlArr.length);
        System.arraycopy(urlArr2, 0, urlArr4, urlArr.length, urlArr2.length);
        System.arraycopy(urlArr3, 0, urlArr4, urlArr2.length + urlArr.length, urlArr3.length);
        if (file != null) {
            urlArr4[length - 1] = new URL(file.toURI().toASCIIString());
        }
        return urlArr4;
    }

    private void setProperty(String str, String str2) {
        if (this.launchDiag) {
            System.out.println("Setting \"" + str + "\" to \"" + str2 + "\"");
        }
        System.setProperty(str, str2);
    }

    private void logPath(String str, File file) {
        if (this.launchDiag) {
            System.out.println(str + "= \"" + file + "\"");
        }
    }
}
