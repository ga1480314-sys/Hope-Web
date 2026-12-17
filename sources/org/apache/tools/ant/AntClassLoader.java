package org.apache.tools.ant;

import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.net.MalformedURLException;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.security.CodeSource;
import java.security.ProtectionDomain;
import java.security.cert.Certificate;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.StringTokenizer;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.jar.Manifest;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.launch.Locator;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.apache.tools.ant.util.LoaderUtils;
import org.apache.tools.ant.util.ReflectUtil;
import org.apache.tools.ant.util.StringUtils;
import org.apache.tools.ant.util.VectorSet;
import org.apache.tools.zip.ZipLong;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class AntClassLoader extends ClassLoader implements SubBuildListener, Closeable {
    private static final int BUFFER_SIZE = 8192;
    private static final ZipLong EOCD_SIG;
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final boolean IS_ATLEAST_JAVA9;
    private static final Class[] MR_JARFILE_CTOR_ARGS;
    private static final Object MR_JARFILE_CTOR_RUNTIME_VERSION_VAL;
    private static final int NUMBER_OF_STRINGS = 256;
    private static final ZipLong SINGLE_SEGMENT_SPLIT_MARKER;
    private static Map<String, String> pathMap;
    private boolean ignoreBase;
    private boolean isContextLoaderSaved;
    private Hashtable<File, JarFile> jarFiles;
    private final Vector<String> loaderPackages;
    private ClassLoader parent;
    private boolean parentFirst;
    private final Vector<File> pathComponents;
    private Project project;
    private ClassLoader savedContextLoader;
    private final Vector<String> systemPackages;

    @Override // org.apache.tools.ant.BuildListener
    public void buildStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void messageLogged(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.SubBuildListener
    public void subBuildStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void targetFinished(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void targetStarted(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskFinished(BuildEvent buildEvent) {
    }

    @Override // org.apache.tools.ant.BuildListener
    public void taskStarted(BuildEvent buildEvent) {
    }

    static {
        Class[] clsArr;
        boolean zIsAtLeastJavaVersion = JavaEnvUtils.isAtLeastJavaVersion(JavaEnvUtils.JAVA_9);
        IS_ATLEAST_JAVA9 = zIsAtLeastJavaVersion;
        registerAsParallelCapable();
        Object objInvoke = null;
        if (zIsAtLeastJavaVersion) {
            try {
                clsArr = new Class[]{File.class, Boolean.TYPE, Integer.TYPE, Class.forName("java.lang.Runtime$Version")};
                try {
                    objInvoke = Runtime.class.getDeclaredMethod("version", new Class[0]).invoke(null, new Object[0]);
                } catch (Exception unused) {
                }
            } catch (Exception unused2) {
                clsArr = null;
            }
            MR_JARFILE_CTOR_ARGS = clsArr;
            MR_JARFILE_CTOR_RUNTIME_VERSION_VAL = objInvoke;
        } else {
            MR_JARFILE_CTOR_ARGS = null;
            MR_JARFILE_CTOR_RUNTIME_VERSION_VAL = null;
        }
        pathMap = Collections.synchronizedMap(new HashMap());
        EOCD_SIG = new ZipLong(101010256L);
        SINGLE_SEGMENT_SPLIT_MARKER = new ZipLong(808471376L);
    }

    private class ResourceEnumeration implements Enumeration<URL> {
        private URL nextResource;
        private int pathElementsIndex = 0;
        private final String resourceName;

        ResourceEnumeration(String str) {
            this.resourceName = str;
            findNextResource();
        }

        @Override // java.util.Enumeration
        public boolean hasMoreElements() {
            return this.nextResource != null;
        }

        @Override // java.util.Enumeration
        public URL nextElement() {
            URL url = this.nextResource;
            if (url == null) {
                throw new NoSuchElementException();
            }
            findNextResource();
            return url;
        }

        private void findNextResource() {
            URL resourceURL = null;
            while (this.pathElementsIndex < AntClassLoader.this.pathComponents.size() && resourceURL == null) {
                try {
                    resourceURL = AntClassLoader.this.getResourceURL((File) AntClassLoader.this.pathComponents.elementAt(this.pathElementsIndex), this.resourceName);
                    this.pathElementsIndex++;
                } catch (BuildException unused) {
                }
            }
            this.nextResource = resourceURL;
        }
    }

    public AntClassLoader(ClassLoader classLoader, Project project, Path path) {
        this.pathComponents = new VectorSet();
        this.parentFirst = true;
        this.systemPackages = new Vector<>();
        this.loaderPackages = new Vector<>();
        this.ignoreBase = false;
        this.parent = null;
        this.jarFiles = new Hashtable<>();
        this.savedContextLoader = null;
        this.isContextLoaderSaved = false;
        setParent(classLoader);
        setClassPath(path);
        setProject(project);
    }

    public AntClassLoader() {
        this.pathComponents = new VectorSet();
        this.parentFirst = true;
        this.systemPackages = new Vector<>();
        this.loaderPackages = new Vector<>();
        this.ignoreBase = false;
        this.parent = null;
        this.jarFiles = new Hashtable<>();
        this.savedContextLoader = null;
        this.isContextLoaderSaved = false;
        setParent(null);
    }

    public AntClassLoader(Project project, Path path) {
        this.pathComponents = new VectorSet();
        this.parentFirst = true;
        this.systemPackages = new Vector<>();
        this.loaderPackages = new Vector<>();
        this.ignoreBase = false;
        this.parent = null;
        this.jarFiles = new Hashtable<>();
        this.savedContextLoader = null;
        this.isContextLoaderSaved = false;
        setParent(null);
        setProject(project);
        setClassPath(path);
    }

    public AntClassLoader(ClassLoader classLoader, Project project, Path path, boolean z) {
        this(project, path);
        if (classLoader != null) {
            setParent(classLoader);
        }
        setParentFirst(z);
        addJavaLibraries();
    }

    public AntClassLoader(Project project, Path path, boolean z) {
        this(null, project, path, z);
    }

    public AntClassLoader(ClassLoader classLoader, boolean z) {
        this.pathComponents = new VectorSet();
        this.parentFirst = true;
        this.systemPackages = new Vector<>();
        this.loaderPackages = new Vector<>();
        this.ignoreBase = false;
        this.parent = null;
        this.jarFiles = new Hashtable<>();
        this.savedContextLoader = null;
        this.isContextLoaderSaved = false;
        setParent(classLoader);
        this.project = null;
        this.parentFirst = z;
    }

    public void setProject(Project project) {
        this.project = project;
        if (project != null) {
            project.addBuildListener(this);
        }
    }

    public void setClassPath(Path path) {
        this.pathComponents.removeAllElements();
        if (path != null) {
            for (String str : path.concatSystemClasspath("ignore").list()) {
                try {
                    addPathElement(str);
                } catch (BuildException e) {
                    log("Ignoring path element " + str + " from classpath due to exception " + e, 4);
                }
            }
        }
    }

    public void setParent(ClassLoader classLoader) {
        if (classLoader == null) {
            classLoader = AntClassLoader.class.getClassLoader();
        }
        this.parent = classLoader;
    }

    public void setParentFirst(boolean z) {
        this.parentFirst = z;
    }

    protected void log(String str, int i) {
        Project project = this.project;
        if (project != null) {
            project.log(str, i);
        } else if (i < 2) {
            System.err.println(str);
        }
    }

    public void setThreadContextLoader() {
        if (this.isContextLoaderSaved) {
            throw new BuildException("Context loader has not been reset");
        }
        if (LoaderUtils.isContextLoaderAvailable()) {
            this.savedContextLoader = LoaderUtils.getContextClassLoader();
            Project project = this.project;
            LoaderUtils.setContextClassLoader((project == null || !"only".equals(project.getProperty(MagicNames.BUILD_SYSCLASSPATH))) ? this : getClass().getClassLoader());
            this.isContextLoaderSaved = true;
        }
    }

    public void resetThreadContextLoader() {
        if (LoaderUtils.isContextLoaderAvailable() && this.isContextLoaderSaved) {
            LoaderUtils.setContextClassLoader(this.savedContextLoader);
            this.savedContextLoader = null;
            this.isContextLoaderSaved = false;
        }
    }

    public void addPathElement(String str) throws BuildException {
        Project project = this.project;
        try {
            addPathFile(project != null ? project.resolveFile(str) : new File(str));
        } catch (IOException e) {
            throw new BuildException(e);
        }
    }

    public void addPathComponent(File file) {
        if (this.pathComponents.contains(file)) {
            return;
        }
        this.pathComponents.addElement(file);
    }

    protected void addPathFile(File file) throws IOException {
        if (!this.pathComponents.contains(file)) {
            this.pathComponents.addElement(file);
        }
        if (file.isDirectory()) {
            return;
        }
        String str = file.getAbsolutePath() + file.lastModified() + "-" + file.length();
        String str2 = pathMap.get(str);
        if (str2 == null) {
            JarFile jarFileNewJarFile = newJarFile(file);
            try {
                Manifest manifest = jarFileNewJarFile.getManifest();
                if (manifest == null) {
                    if (jarFileNewJarFile != null) {
                        jarFileNewJarFile.close();
                        return;
                    }
                    return;
                } else {
                    String value = manifest.getMainAttributes().getValue(Attributes.Name.CLASS_PATH);
                    if (jarFileNewJarFile != null) {
                        jarFileNewJarFile.close();
                    }
                    str2 = value == null ? "" : value;
                    pathMap.put(str, str2);
                }
            } catch (Throwable th) {
                if (jarFileNewJarFile != null) {
                    try {
                        jarFileNewJarFile.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
        if (str2.isEmpty()) {
            return;
        }
        URL fileURL = FILE_UTILS.getFileURL(file);
        StringTokenizer stringTokenizer = new StringTokenizer(str2);
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            URL url = new URL(fileURL, strNextToken);
            if (!url.getProtocol().equals("file")) {
                log("Skipping jar library " + strNextToken + " since only relative URLs are supported by this loader", 3);
            } else {
                File file2 = new File(Locator.decodeUri(url.getFile()));
                if (file2.exists() && !isInPath(file2)) {
                    addPathFile(file2);
                }
            }
        }
    }

    public String getClasspath() {
        StringBuilder sb = new StringBuilder();
        for (File file : this.pathComponents) {
            if (sb.length() > 0) {
                sb.append(File.pathSeparator);
            }
            sb.append(file.getAbsolutePath());
        }
        return sb.toString();
    }

    public synchronized void setIsolated(boolean z) {
        this.ignoreBase = z;
    }

    @Deprecated
    public static void initializeClass(Class<?> cls) {
        Constructor<?> constructor;
        Constructor<?>[] declaredConstructors = cls.getDeclaredConstructors();
        if (declaredConstructors == null || declaredConstructors.length <= 0 || (constructor = declaredConstructors[0]) == null) {
            return;
        }
        try {
            constructor.newInstance(new String[256]);
        } catch (Exception unused) {
        }
    }

    public void addSystemPackageRoot(String str) {
        Vector<String> vector = this.systemPackages;
        StringBuilder sbAppend = new StringBuilder().append(str);
        String str2 = BranchConfig.LOCAL_REPOSITORY;
        if (str.endsWith(BranchConfig.LOCAL_REPOSITORY)) {
            str2 = "";
        }
        vector.addElement(sbAppend.append(str2).toString());
    }

    public void addLoaderPackageRoot(String str) {
        Vector<String> vector = this.loaderPackages;
        StringBuilder sbAppend = new StringBuilder().append(str);
        String str2 = BranchConfig.LOCAL_REPOSITORY;
        if (str.endsWith(BranchConfig.LOCAL_REPOSITORY)) {
            str2 = "";
        }
        vector.addElement(sbAppend.append(str2).toString());
    }

    public Class<?> forceLoadClass(String str) throws ClassNotFoundException {
        log("force loading " + str, 4);
        Class<?> clsFindLoadedClass = findLoadedClass(str);
        return clsFindLoadedClass == null ? findClass(str) : clsFindLoadedClass;
    }

    public Class<?> forceLoadSystemClass(String str) throws ClassNotFoundException {
        log("force system loading " + str, 4);
        Class<?> clsFindLoadedClass = findLoadedClass(str);
        return clsFindLoadedClass == null ? findBaseClass(str) : clsFindLoadedClass;
    }

    @Override // java.lang.ClassLoader
    public InputStream getResourceAsStream(String str) {
        InputStream inputStreamLoadBaseResource = isParentFirst(str) ? loadBaseResource(str) : null;
        if (inputStreamLoadBaseResource != null) {
            log("ResourceStream for " + str + " loaded from parent loader", 4);
        } else {
            inputStreamLoadBaseResource = loadResource(str);
            if (inputStreamLoadBaseResource != null) {
                log("ResourceStream for " + str + " loaded from ant loader", 4);
            }
        }
        if (inputStreamLoadBaseResource == null && !isParentFirst(str)) {
            if (this.ignoreBase) {
                inputStreamLoadBaseResource = getRootLoader() != null ? getRootLoader().getResourceAsStream(str) : null;
            } else {
                inputStreamLoadBaseResource = loadBaseResource(str);
            }
            if (inputStreamLoadBaseResource != null) {
                log("ResourceStream for " + str + " loaded from parent loader", 4);
            }
        }
        if (inputStreamLoadBaseResource == null) {
            log("Couldn't load ResourceStream for " + str, 4);
        }
        return inputStreamLoadBaseResource;
    }

    private InputStream loadResource(final String str) {
        return (InputStream) this.pathComponents.stream().map(new Function() { // from class: org.apache.tools.ant.AntClassLoader$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2033lambda$loadResource$0$orgapachetoolsantAntClassLoader(str, (File) obj);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.AntClassLoader$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((InputStream) obj);
            }
        }).findFirst().orElse(null);
    }

    private InputStream loadBaseResource(String str) {
        ClassLoader classLoader = this.parent;
        return classLoader == null ? super.getResourceAsStream(str) : classLoader.getResourceAsStream(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: getResourceStream, reason: merged with bridge method [inline-methods] */
    public InputStream m2033lambda$loadResource$0$orgapachetoolsantAntClassLoader(File file, String str) {
        try {
            JarFile jarFile = this.jarFiles.get(file);
            if (jarFile == null && file.isDirectory()) {
                File file2 = new File(file, str);
                if (file2.exists()) {
                    return Files.newInputStream(file2.toPath(), new OpenOption[0]);
                }
            } else {
                if (jarFile == null) {
                    if (!file.exists()) {
                        return null;
                    }
                    this.jarFiles.put(file, newJarFile(file));
                    jarFile = this.jarFiles.get(file);
                }
                JarEntry jarEntry = jarFile.getJarEntry(str);
                if (jarEntry != null) {
                    return jarFile.getInputStream(jarEntry);
                }
            }
        } catch (Exception e) {
            log("Ignoring Exception " + e.getClass().getName() + ": " + e.getMessage() + " reading resource " + str + " from " + file, 3);
        }
        return null;
    }

    private boolean isParentFirst(final String str) {
        Stream stream = this.loaderPackages.stream();
        Objects.requireNonNull(str);
        if (stream.noneMatch(new Predicate() { // from class: org.apache.tools.ant.AntClassLoader$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return str.startsWith((String) obj);
            }
        })) {
            Stream stream2 = this.systemPackages.stream();
            Objects.requireNonNull(str);
            if (stream2.anyMatch(new Predicate() { // from class: org.apache.tools.ant.AntClassLoader$$ExternalSyntheticLambda2
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return str.startsWith((String) obj);
                }
            }) || this.parentFirst) {
                return true;
            }
        }
        return false;
    }

    private ClassLoader getRootLoader() {
        ClassLoader classLoader = getClass().getClassLoader();
        while (classLoader != null && classLoader.getParent() != null) {
            classLoader = classLoader.getParent();
        }
        return classLoader;
    }

    @Override // java.lang.ClassLoader
    public URL getResource(String str) {
        URL url;
        if (isParentFirst(str)) {
            ClassLoader classLoader = this.parent;
            url = classLoader == null ? super.getResource(str) : classLoader.getResource(str);
        } else {
            url = null;
        }
        if (url != null) {
            log("Resource " + str + " loaded from parent loader", 4);
        } else {
            url = getUrl(str);
        }
        if (url == null && !isParentFirst(str)) {
            if (this.ignoreBase) {
                url = getRootLoader() != null ? getRootLoader().getResource(str) : null;
            } else {
                ClassLoader classLoader2 = this.parent;
                url = classLoader2 == null ? super.getResource(str) : classLoader2.getResource(str);
            }
            if (url != null) {
                log("Resource " + str + " loaded from parent loader", 4);
            }
        }
        if (url == null) {
            log("Couldn't load Resource " + str, 4);
        }
        return url;
    }

    private URL getUrl(String str) {
        Iterator<File> it = this.pathComponents.iterator();
        URL resourceURL = null;
        while (it.hasNext()) {
            resourceURL = getResourceURL(it.next(), str);
            if (resourceURL != null) {
                log("Resource " + str + " loaded from ant loader", 4);
                break;
            }
        }
        return resourceURL;
    }

    public Enumeration<URL> getNamedResources(String str) throws IOException {
        return findResources(str, false);
    }

    @Override // java.lang.ClassLoader
    protected URL findResource(String str) {
        return getUrl(str);
    }

    @Override // java.lang.ClassLoader
    protected Enumeration<URL> findResources(String str) throws IOException {
        return findResources(str, true);
    }

    protected Enumeration<URL> findResources(String str, boolean z) throws IOException {
        Enumeration<URL> enumerationEmptyEnumeration;
        ResourceEnumeration resourceEnumeration = new ResourceEnumeration(str);
        ClassLoader classLoader = this.parent;
        if (classLoader != null && !z) {
            enumerationEmptyEnumeration = classLoader.getResources(str);
        } else {
            enumerationEmptyEnumeration = Collections.emptyEnumeration();
        }
        if (isParentFirst(str)) {
            return append(enumerationEmptyEnumeration, resourceEnumeration);
        }
        if (this.ignoreBase) {
            return getRootLoader() == null ? resourceEnumeration : append(resourceEnumeration, getRootLoader().getResources(str));
        }
        return append(resourceEnumeration, enumerationEmptyEnumeration);
    }

    private static Enumeration<URL> append(Enumeration<URL> enumeration, Enumeration<URL> enumeration2) {
        return (Enumeration) Stream.concat(Collections.list(enumeration).stream(), Collections.list(enumeration2).stream()).collect(Collectors.collectingAndThen(Collectors.toList(), new Function() { // from class: org.apache.tools.ant.AntClassLoader$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Collections.enumeration((List) obj);
            }
        }));
    }

    protected URL getResourceURL(File file, String str) {
        try {
            JarFile jarFile = this.jarFiles.get(file);
            if (jarFile == null && file.isDirectory()) {
                File file2 = new File(file, str);
                if (file2.exists()) {
                    try {
                        return FILE_UTILS.getFileURL(file2);
                    } catch (MalformedURLException unused) {
                        return null;
                    }
                }
            } else {
                if (jarFile == null) {
                    if (!file.exists()) {
                        return null;
                    }
                    if (!isZip(file)) {
                        log("CLASSPATH element " + file + " is not a JAR.", 1);
                        return null;
                    }
                    this.jarFiles.put(file, newJarFile(file));
                    jarFile = this.jarFiles.get(file);
                }
                JarEntry jarEntry = jarFile.getJarEntry(str);
                if (jarEntry != null) {
                    try {
                        return new URL("jar:" + FILE_UTILS.getFileURL(file) + "!/" + jarEntry);
                    } catch (MalformedURLException unused2) {
                        return null;
                    }
                }
            }
        } catch (Exception e) {
            log(("Unable to obtain resource from " + file + ": ") + e, 1);
            log(StringUtils.getStackTrace(e), 1);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x008c A[Catch: all -> 0x0092, TRY_LEAVE, TryCatch #0 {, blocks: (B:4:0x0009, B:8:0x0011, B:11:0x0018, B:22:0x008c, B:15:0x004e, B:13:0x0033, B:18:0x006b, B:20:0x006f, B:25:0x0091), top: B:29:0x0009, inners: #1, #2 }] */
    @Override // java.lang.ClassLoader
    protected synchronized Class<?> loadClass(String str, boolean z) throws ClassNotFoundException {
        Class<?> clsFindBaseClass;
        Class<?> clsFindClass;
        Class<?> clsFindLoadedClass = findLoadedClass(str);
        if (clsFindLoadedClass != null) {
            return clsFindLoadedClass;
        }
        if (isParentFirst(str)) {
            try {
                clsFindClass = findBaseClass(str);
                log("Class " + str + " loaded from parent loader (parentFirst)", 4);
            } catch (ClassNotFoundException unused) {
                clsFindClass = findClass(str);
                log("Class " + str + " loaded from ant loader (parentFirst)", 4);
            }
            if (z) {
                resolveClass(clsFindClass);
            }
            return clsFindClass;
        }
        try {
            clsFindBaseClass = findClass(str);
            log("Class " + str + " loaded from ant loader", 4);
        } catch (ClassNotFoundException e) {
            if (this.ignoreBase) {
                throw e;
            }
            clsFindBaseClass = findBaseClass(str);
            log("Class " + str + " loaded from parent loader", 4);
        }
        clsFindClass = clsFindBaseClass;
        if (z) {
            resolveClass(clsFindClass);
        }
        return clsFindClass;
    }

    private String getClassFilename(String str) {
        return str.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR) + ".class";
    }

    protected Class<?> defineClassFromData(File file, byte[] bArr, String str) throws IOException {
        definePackage(file, str);
        ProtectionDomain protectionDomain = Project.class.getProtectionDomain();
        return defineClass(str, bArr, 0, bArr.length, new ProtectionDomain(new CodeSource(FILE_UTILS.getFileURL(file), getCertificates(file, getClassFilename(str))), protectionDomain.getPermissions(), this, protectionDomain.getPrincipals()));
    }

    protected void definePackage(File file, String str) throws IOException {
        int iLastIndexOf = str.lastIndexOf(46);
        if (iLastIndexOf == -1) {
            return;
        }
        String strSubstring = str.substring(0, iLastIndexOf);
        if (getPackage(strSubstring) != null) {
            return;
        }
        Manifest jarManifest = getJarManifest(file);
        if (jarManifest == null) {
            definePackage(strSubstring, null, null, null, null, null, null, null);
        } else {
            definePackage(file, strSubstring, jarManifest);
        }
    }

    private Manifest getJarManifest(File file) throws IOException {
        JarFile jarFile;
        if (file.isDirectory() || (jarFile = this.jarFiles.get(file)) == null) {
            return null;
        }
        return jarFile.getManifest();
    }

    private Certificate[] getCertificates(File file, String str) {
        JarFile jarFile;
        JarEntry jarEntry;
        if (file.isDirectory() || (jarFile = this.jarFiles.get(file)) == null || (jarEntry = jarFile.getJarEntry(str)) == null) {
            return null;
        }
        return jarEntry.getCertificates();
    }

    protected void definePackage(File file, String str, Manifest manifest) {
        String value;
        String value2;
        String value3;
        String value4;
        String value5;
        String value6;
        String value7;
        URL url;
        Attributes attributes = manifest.getAttributes(str.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR) + "/");
        if (attributes != null) {
            value2 = attributes.getValue(Attributes.Name.SPECIFICATION_TITLE);
            value3 = attributes.getValue(Attributes.Name.SPECIFICATION_VENDOR);
            value4 = attributes.getValue(Attributes.Name.SPECIFICATION_VERSION);
            value5 = attributes.getValue(Attributes.Name.IMPLEMENTATION_TITLE);
            value6 = attributes.getValue(Attributes.Name.IMPLEMENTATION_VENDOR);
            value7 = attributes.getValue(Attributes.Name.IMPLEMENTATION_VERSION);
            value = attributes.getValue(Attributes.Name.SEALED);
        } else {
            value = null;
            value2 = null;
            value3 = null;
            value4 = null;
            value5 = null;
            value6 = null;
            value7 = null;
        }
        Attributes mainAttributes = manifest.getMainAttributes();
        if (mainAttributes != null) {
            if (value2 == null) {
                value2 = mainAttributes.getValue(Attributes.Name.SPECIFICATION_TITLE);
            }
            if (value3 == null) {
                value3 = mainAttributes.getValue(Attributes.Name.SPECIFICATION_VENDOR);
            }
            if (value4 == null) {
                value4 = mainAttributes.getValue(Attributes.Name.SPECIFICATION_VERSION);
            }
            if (value5 == null) {
                value5 = mainAttributes.getValue(Attributes.Name.IMPLEMENTATION_TITLE);
            }
            if (value6 == null) {
                value6 = mainAttributes.getValue(Attributes.Name.IMPLEMENTATION_VENDOR);
            }
            if (value7 == null) {
                value7 = mainAttributes.getValue(Attributes.Name.IMPLEMENTATION_VERSION);
            }
            if (value == null) {
                value = mainAttributes.getValue(Attributes.Name.SEALED);
            }
        }
        String str2 = value6;
        String str3 = value7;
        String str4 = value3;
        String str5 = value5;
        String str6 = value4;
        String str7 = value2;
        if (value == null || !value.equalsIgnoreCase("true")) {
            url = null;
        } else {
            try {
                url = new URL(FileUtils.getFileUtils().toURI(file.getAbsolutePath()));
            } catch (MalformedURLException unused) {
                url = null;
            }
        }
        definePackage(str, str7, str6, str4, str5, str3, str2, url);
    }

    private Class<?> getClassFromStream(InputStream inputStream, String str, File file) throws IOException, SecurityException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int i = inputStream.read(bArr, 0, 8192);
            if (i != -1) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                return defineClassFromData(file, byteArrayOutputStream.toByteArray(), str);
            }
        }
    }

    @Override // java.lang.ClassLoader
    public Class<?> findClass(String str) throws ClassNotFoundException {
        log("Finding class " + str, 4);
        return findClassInComponents(str);
    }

    protected boolean isInPath(File file) {
        return this.pathComponents.contains(file);
    }

    private Class<?> findClassInComponents(String str) throws ClassNotFoundException {
        String classFilename = getClassFilename(str);
        for (File file : this.pathComponents) {
            try {
                InputStream inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader = m2033lambda$loadResource$0$orgapachetoolsantAntClassLoader(file, classFilename);
                if (inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader != null) {
                    try {
                        log("Loaded from " + file + org.apache.commons.lang3.StringUtils.SPACE + classFilename, 4);
                        Class<?> classFromStream = getClassFromStream(inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader, str, file);
                        if (inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader != null) {
                            inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader.close();
                        }
                        return classFromStream;
                    } catch (Throwable th) {
                        if (inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader != null) {
                            try {
                                inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                        }
                        throw th;
                    }
                }
                if (inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader != null) {
                    inputStreamM2033lambda$loadResource$0$orgapachetoolsantAntClassLoader.close();
                }
            } catch (IOException e) {
                log("Exception reading component " + file + " (reason: " + e.getMessage() + ")", 3);
            } catch (SecurityException e2) {
                throw e2;
            }
        }
        throw new ClassNotFoundException(str);
    }

    private Class<?> findBaseClass(String str) throws ClassNotFoundException {
        ClassLoader classLoader = this.parent;
        return classLoader == null ? findSystemClass(str) : classLoader.loadClass(str);
    }

    public synchronized void cleanup() {
        Iterator<JarFile> it = this.jarFiles.values().iterator();
        while (it.hasNext()) {
            FileUtils.close(it.next());
        }
        this.jarFiles = new Hashtable<>();
        Project project = this.project;
        if (project != null) {
            project.removeBuildListener(this);
        }
        this.project = null;
    }

    public ClassLoader getConfiguredParent() {
        return this.parent;
    }

    @Override // org.apache.tools.ant.BuildListener
    public void buildFinished(BuildEvent buildEvent) {
        cleanup();
    }

    @Override // org.apache.tools.ant.SubBuildListener
    public void subBuildFinished(BuildEvent buildEvent) {
        if (buildEvent.getProject() == this.project) {
            cleanup();
        }
    }

    public void addJavaLibraries() {
        JavaEnvUtils.getJrePackages().forEach(new Consumer() { // from class: org.apache.tools.ant.AntClassLoader$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.addSystemPackageRoot((String) obj);
            }
        });
    }

    public String toString() {
        return "AntClassLoader[" + getClasspath() + "]";
    }

    @Override // java.lang.ClassLoader
    public Enumeration<URL> getResources(String str) throws IOException {
        return getNamedResources(str);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        cleanup();
    }

    public static AntClassLoader newAntClassLoader(ClassLoader classLoader, Project project, Path path, boolean z) {
        return new AntClassLoader(classLoader, project, path, z);
    }

    private static boolean isZip(File file) throws IOException {
        byte[] bArr = new byte[4];
        if (!readFully(file, bArr)) {
            return false;
        }
        ZipLong zipLong = new ZipLong(bArr);
        return ZipLong.LFH_SIG.equals(zipLong) || EOCD_SIG.equals(zipLong) || ZipLong.DD_SIG.equals(zipLong) || SINGLE_SEGMENT_SPLIT_MARKER.equals(zipLong);
    }

    private static boolean readFully(File file, byte[] bArr) throws IOException {
        InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
        try {
            int length = bArr.length;
            int i = 0;
            while (i != length) {
                int i2 = inputStreamNewInputStream.read(bArr, i, length - i);
                if (i2 == -1) {
                    break;
                }
                i += i2;
            }
            boolean z = i == length;
            if (inputStreamNewInputStream != null) {
                inputStreamNewInputStream.close();
            }
            return z;
        } catch (Throwable th) {
            if (inputStreamNewInputStream != null) {
                try {
                    inputStreamNewInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private static JarFile newJarFile(File file) throws IOException {
        Class[] clsArr;
        Object obj;
        if (!IS_ATLEAST_JAVA9 || (clsArr = MR_JARFILE_CTOR_ARGS) == null || (obj = MR_JARFILE_CTOR_RUNTIME_VERSION_VAL) == null) {
            return new JarFile(file);
        }
        return (JarFile) ReflectUtil.newInstance(JarFile.class, clsArr, new Object[]{file, true, 1, obj});
    }
}
