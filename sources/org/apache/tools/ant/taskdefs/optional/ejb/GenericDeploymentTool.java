package org.apache.tools.ant.taskdefs.optional.ejb;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Collections;
import java.util.HashSet;
import java.util.Hashtable;
import java.util.Map;
import java.util.Set;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import java.util.zip.ZipEntry;
import javax.xml.parsers.SAXParser;
import org.apache.commons.lang3.ClassUtils;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Location;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.depend.DependencyAnalyzer;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes2.dex */
public class GenericDeploymentTool implements EJBDeploymentTool {
    public static final String ANALYZER_CLASS_FULL = "org.apache.tools.ant.util.depend.bcel.FullAnalyzer";
    public static final String ANALYZER_CLASS_SUPER = "org.apache.tools.ant.util.depend.bcel.AncestorAnalyzer";
    public static final String ANALYZER_FULL = "full";
    public static final String ANALYZER_NONE = "none";
    public static final String ANALYZER_SUPER = "super";
    public static final String DEFAULT_ANALYZER = "super";
    public static final int DEFAULT_BUFFER_SIZE = 1024;
    protected static final String EJB_DD = "ejb-jar.xml";
    public static final int JAR_COMPRESS_LEVEL = 9;
    protected static final String MANIFEST = "META-INF/MANIFEST.MF";
    protected static final String META_DIR = "META-INF/";
    private Set<String> addedfiles;
    private Path classpath;
    private EjbJar.Config config;
    private DependencyAnalyzer dependencyAnalyzer;
    private File destDir;
    private DescriptorHandler handler;
    private Task task;
    private String genericJarSuffix = "-generic.jar";
    private ClassLoader classpathLoader = null;

    protected void addVendorFiles(Hashtable<String, File> hashtable, String str) {
    }

    protected void checkConfiguration(String str, SAXParser sAXParser) throws BuildException {
    }

    protected void registerKnownDTDs(DescriptorHandler descriptorHandler) {
    }

    public void setDestdir(File file) {
        this.destDir = file;
    }

    protected File getDestDir() {
        return this.destDir;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.EJBDeploymentTool
    public void setTask(Task task) {
        this.task = task;
    }

    protected Task getTask() {
        return this.task;
    }

    protected EjbJar.Config getConfig() {
        return this.config;
    }

    protected boolean usingBaseJarName() {
        return this.config.baseJarName != null;
    }

    public void setGenericJarSuffix(String str) {
        this.genericJarSuffix = str;
    }

    public Path createClasspath() {
        if (this.classpath == null) {
            this.classpath = new Path(this.task.getProject());
        }
        return this.classpath.createPath();
    }

    public void setClasspath(Path path) {
        this.classpath = path;
    }

    protected Path getCombinedClasspath() {
        Path path = this.classpath;
        if (this.config.classpath == null) {
            return path;
        }
        if (path == null) {
            return this.config.classpath;
        }
        path.append(this.config.classpath);
        return path;
    }

    protected void log(String str, int i) {
        getTask().log(str, i);
    }

    protected Location getLocation() {
        return getTask().getLocation();
    }

    private void createAnalyzer() {
        String str = this.config.analyzer;
        if (str == null) {
            str = "super";
        }
        if (str.equals("none")) {
            return;
        }
        str.hashCode();
        if (str.equals(ANALYZER_FULL)) {
            str = "org.apache.tools.ant.util.depend.bcel.FullAnalyzer";
        } else if (str.equals("super")) {
            str = ANALYZER_CLASS_SUPER;
        }
        try {
            DependencyAnalyzer dependencyAnalyzer = (DependencyAnalyzer) Class.forName(str).asSubclass(DependencyAnalyzer.class).getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
            this.dependencyAnalyzer = dependencyAnalyzer;
            dependencyAnalyzer.addClassPath(new Path(this.task.getProject(), this.config.srcDir.getPath()));
            this.dependencyAnalyzer.addClassPath(this.config.classpath);
        } catch (Exception e) {
            this.dependencyAnalyzer = null;
            this.task.log("Unable to load dependency analyzer: " + str + " - exception: " + e.getMessage(), 1);
        } catch (NoClassDefFoundError e2) {
            this.dependencyAnalyzer = null;
            this.task.log("Unable to load dependency analyzer: " + str + " - dependent class not found: " + e2.getMessage(), 1);
        }
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.EJBDeploymentTool
    public void configure(EjbJar.Config config) {
        this.config = config;
        createAnalyzer();
        this.classpathLoader = null;
    }

    protected void addFileToJar(JarOutputStream jarOutputStream, File file, String str) throws BuildException {
        if (this.addedfiles.contains(str)) {
            return;
        }
        try {
            InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
            try {
                jarOutputStream.putNextEntry(new ZipEntry(str.replace('\\', FastIgnoreRule.PATH_SEPARATOR)));
                byte[] bArr = new byte[2048];
                int i = 0;
                do {
                    jarOutputStream.write(bArr, 0, i);
                    i = inputStreamNewInputStream.read(bArr, 0, 2048);
                } while (i != -1);
                this.addedfiles.add(str);
                if (inputStreamNewInputStream != null) {
                    inputStreamNewInputStream.close();
                }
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
        } catch (IOException e) {
            log("WARNING: IOException while adding entry " + str + " to jarfile from " + file.getPath() + StringUtils.SPACE + e.getClass().getName() + "-" + e.getMessage(), 1);
        }
    }

    protected DescriptorHandler getDescriptorHandler(File file) {
        DescriptorHandler descriptorHandler = new DescriptorHandler(getTask(), file);
        registerKnownDTDs(descriptorHandler);
        for (EjbJar.DTDLocation dTDLocation : getConfig().dtdLocations) {
            descriptorHandler.registerDTD(dTDLocation.getPublicId(), dTDLocation.getLocation());
        }
        return descriptorHandler;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.EJBDeploymentTool
    public void processDescriptor(String str, SAXParser sAXParser) {
        checkConfiguration(str, sAXParser);
        try {
            this.handler = getDescriptorHandler(this.config.srcDir);
            Hashtable<String, File> ejbFiles = parseEjbFiles(str, sAXParser);
            addSupportClasses(ejbFiles);
            String jarBaseName = getJarBaseName(str);
            String vendorDDPrefix = getVendorDDPrefix(jarBaseName, str);
            File manifestFile = getManifestFile(vendorDDPrefix);
            if (manifestFile != null) {
                ejbFiles.put("META-INF/MANIFEST.MF", manifestFile);
            }
            ejbFiles.put("META-INF/ejb-jar.xml", new File(this.config.descriptorDir, str));
            addVendorFiles(ejbFiles, vendorDDPrefix);
            checkAndAddDependants(ejbFiles);
            if (this.config.flatDestDir && !jarBaseName.isEmpty()) {
                int iLastIndexOf = jarBaseName.lastIndexOf(File.separator);
                if (iLastIndexOf == -1) {
                    iLastIndexOf = 0;
                }
                jarBaseName = jarBaseName.substring(iLastIndexOf, jarBaseName.length());
            }
            File vendorOutputJarFile = getVendorOutputJarFile(jarBaseName);
            if (needToRebuild(ejbFiles, vendorOutputJarFile)) {
                log("building " + vendorOutputJarFile.getName() + " with " + ejbFiles.size() + " files", 2);
                writeJar(jarBaseName, vendorOutputJarFile, ejbFiles, getPublicId());
            } else {
                log(vendorOutputJarFile.toString() + " is up to date.", 3);
            }
        } catch (IOException e) {
            throw new BuildException("IOException while parsing'" + str + "'.  This probably indicates that the descriptor doesn't exist. Details: " + e.getMessage(), e);
        } catch (SAXException e2) {
            throw new BuildException("SAXException while parsing '" + str + "'. This probably indicates badly-formed XML.  Details: " + e2.getMessage(), e2);
        }
    }

    protected Hashtable<String, File> parseEjbFiles(String str, SAXParser sAXParser) throws SAXException, IOException {
        InputStream inputStreamNewInputStream = Files.newInputStream(new File(this.config.descriptorDir, str).toPath(), new OpenOption[0]);
        try {
            sAXParser.parse(new InputSource(inputStreamNewInputStream), this.handler);
            Hashtable<String, File> files = this.handler.getFiles();
            if (inputStreamNewInputStream != null) {
                inputStreamNewInputStream.close();
            }
            return files;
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

    protected void addSupportClasses(Hashtable<String, File> hashtable) {
        Project project = this.task.getProject();
        for (FileSet fileSet : this.config.supportFileSets) {
            File dir = fileSet.getDir(project);
            for (String str : fileSet.getDirectoryScanner(project).getIncludedFiles()) {
                hashtable.put(str, new File(dir, str));
            }
        }
    }

    protected String getJarBaseName(String str) {
        int iIndexOf;
        if (EjbJar.NamingScheme.BASEJARNAME.equals(this.config.namingScheme.getValue())) {
            int iLastIndexOf = str.replace('\\', FastIgnoreRule.PATH_SEPARATOR).lastIndexOf(47);
            return (iLastIndexOf != -1 ? str.substring(0, iLastIndexOf + 1) : "") + this.config.baseJarName;
        }
        if (EjbJar.NamingScheme.DESCRIPTOR.equals(this.config.namingScheme.getValue())) {
            int iLastIndexOf2 = str.lastIndexOf(File.separator);
            if (iLastIndexOf2 != -1) {
                iIndexOf = str.indexOf(this.config.baseNameTerminator, iLastIndexOf2);
            } else {
                iIndexOf = str.indexOf(this.config.baseNameTerminator);
            }
            if (iIndexOf != -1) {
                return str.substring(0, iIndexOf);
            }
            throw new BuildException("Unable to determine jar name from descriptor \"%s\"", str);
        }
        if (!EjbJar.NamingScheme.DIRECTORY.equals(this.config.namingScheme.getValue())) {
            return EjbJar.NamingScheme.EJB_NAME.equals(this.config.namingScheme.getValue()) ? this.handler.getEjbName() : "";
        }
        String absolutePath = new File(this.config.descriptorDir, str).getAbsolutePath();
        int iLastIndexOf3 = absolutePath.lastIndexOf(File.separator);
        if (iLastIndexOf3 == -1) {
            throw new BuildException("Unable to determine directory name holding descriptor");
        }
        String strSubstring = absolutePath.substring(0, iLastIndexOf3);
        int iLastIndexOf4 = strSubstring.lastIndexOf(File.separator);
        if (iLastIndexOf4 != -1) {
            strSubstring = strSubstring.substring(iLastIndexOf4 + 1);
        }
        return strSubstring;
    }

    public String getVendorDDPrefix(String str, String str2) {
        if (this.config.namingScheme.getValue().equals(EjbJar.NamingScheme.DESCRIPTOR)) {
            return str + this.config.baseNameTerminator;
        }
        if (!this.config.namingScheme.getValue().equals(EjbJar.NamingScheme.BASEJARNAME) && !this.config.namingScheme.getValue().equals(EjbJar.NamingScheme.EJB_NAME) && !this.config.namingScheme.getValue().equals(EjbJar.NamingScheme.DIRECTORY)) {
            return null;
        }
        int iLastIndexOf = str2.replace('\\', FastIgnoreRule.PATH_SEPARATOR).lastIndexOf(47);
        return iLastIndexOf == -1 ? "" : str2.substring(0, iLastIndexOf + 1);
    }

    File getVendorOutputJarFile(String str) {
        return new File(this.destDir, str + this.genericJarSuffix);
    }

    protected boolean needToRebuild(Hashtable<String, File> hashtable, File file) {
        if (!file.exists()) {
            return true;
        }
        long jLastModified = file.lastModified();
        for (File file2 : hashtable.values()) {
            if (jLastModified < file2.lastModified()) {
                log("Build needed because " + file2.getPath() + " is out of date", 3);
                return true;
            }
        }
        return false;
    }

    protected String getPublicId() {
        return this.handler.getPublicId();
    }

    protected File getManifestFile(String str) {
        File file = new File(getConfig().descriptorDir, str + "manifest.mf");
        if (file.exists()) {
            return file;
        }
        if (this.config.manifest != null) {
            return this.config.manifest;
        }
        return null;
    }

    protected void writeJar(String str, File file, Hashtable<String, File> hashtable, String str2) throws BuildException {
        InputStream resourceAsStream;
        Set<String> set = this.addedfiles;
        if (set == null) {
            this.addedfiles = new HashSet();
        } else {
            set.clear();
        }
        try {
            if (file.exists()) {
                file.delete();
            }
            file.getParentFile().mkdirs();
            file.createNewFile();
            InputStream inputStream = null;
            try {
                try {
                    File file2 = hashtable.get("META-INF/MANIFEST.MF");
                    if (file2 != null && file2.exists()) {
                        resourceAsStream = Files.newInputStream(file2.toPath(), new OpenOption[0]);
                    } else {
                        resourceAsStream = getClass().getResourceAsStream("/org/apache/tools/ant/defaultManifest.mf");
                        if (resourceAsStream == null) {
                            throw new BuildException("Could not find default manifest: %s", "/org/apache/tools/ant/defaultManifest.mf");
                        }
                    }
                    Manifest manifest = new Manifest(resourceAsStream);
                    if (resourceAsStream != null) {
                        resourceAsStream.close();
                    }
                    JarOutputStream jarOutputStream = new JarOutputStream(Files.newOutputStream(file.toPath(), new OpenOption[0]), manifest);
                    try {
                        jarOutputStream.setMethod(8);
                        for (Map.Entry<String, File> entry : hashtable.entrySet()) {
                            String key = entry.getKey();
                            if (!key.equals("META-INF/MANIFEST.MF")) {
                                File value = entry.getValue();
                                log("adding file '" + key + "'", 3);
                                addFileToJar(jarOutputStream, value, key);
                                String[] list = value.getParentFile().list(new InnerClassFilenameFilter(value.getName()));
                                if (list != null) {
                                    for (String str3 : list) {
                                        int iLastIndexOf = key.lastIndexOf(value.getName()) - 1;
                                        key = iLastIndexOf < 0 ? str3 : key.substring(0, iLastIndexOf) + File.separatorChar + str3;
                                        value = new File(this.config.srcDir, key);
                                        log("adding innerclass file '" + key + "'", 3);
                                        addFileToJar(jarOutputStream, value, key);
                                    }
                                }
                            }
                        }
                        jarOutputStream.close();
                    } catch (Throwable th) {
                        try {
                            jarOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (IOException e) {
                    throw new BuildException("Unable to read manifest", e, getLocation());
                }
            } catch (Throwable th3) {
                if (0 != 0) {
                    inputStream.close();
                }
                throw th3;
            }
        } catch (IOException e2) {
            throw new BuildException("IOException while processing ejb-jar file '" + file.toString() + "'. Details: " + e2.getMessage(), e2);
        }
    }

    protected void checkAndAddDependants(Hashtable<String, File> hashtable) throws BuildException {
        DependencyAnalyzer dependencyAnalyzer = this.dependencyAnalyzer;
        if (dependencyAnalyzer == null) {
            return;
        }
        dependencyAnalyzer.reset();
        for (String str : hashtable.keySet()) {
            if (str.endsWith(".class")) {
                this.dependencyAnalyzer.addRootClass(str.substring(0, str.length() - 6).replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR).replace(FastIgnoreRule.PATH_SEPARATOR, ClassUtils.PACKAGE_SEPARATOR_CHAR));
            }
        }
        for (String str2 : Collections.list(this.dependencyAnalyzer.getClassDependencies())) {
            String str3 = str2.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class";
            File file = new File(this.config.srcDir, str3);
            if (file.exists()) {
                hashtable.put(str3, file);
                log("dependent class: " + str2 + " - " + file, 3);
            }
        }
    }

    protected ClassLoader getClassLoaderForBuild() {
        ClassLoader classLoader = this.classpathLoader;
        if (classLoader != null) {
            return classLoader;
        }
        Path combinedClasspath = getCombinedClasspath();
        if (combinedClasspath == null) {
            this.classpathLoader = getClass().getClassLoader();
        } else {
            this.classpathLoader = getTask().getProject().createClassLoader(combinedClasspath);
        }
        return this.classpathLoader;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.EJBDeploymentTool
    public void validateConfigured() throws BuildException {
        File file = this.destDir;
        if (file == null || !file.isDirectory()) {
            throw new BuildException("A valid destination directory must be specified using the \"destdir\" attribute.", getLocation());
        }
    }
}
