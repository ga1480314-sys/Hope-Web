package org.apache.tools.ant.taskdefs.optional.ejb;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Vector;
import java.util.function.BinaryOperator;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.jar.JarOutputStream;
import java.util.stream.Collectors;
import javax.xml.parsers.SAXParser;
import javax.xml.parsers.SAXParserFactory;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.Java;
import org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory;
import org.apache.tools.ant.types.Environment;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes2.dex */
public class WeblogicDeploymentTool extends GenericDeploymentTool {
    protected static final String COMPILER_EJB11 = "weblogic.ejbc";
    protected static final String COMPILER_EJB20 = "weblogic.ejbc20";
    protected static final String DEFAULT_COMPILER = "default";
    protected static final String DEFAULT_WL51_DTD_LOCATION = "/weblogic/ejb/deployment/xml/weblogic-ejb-jar.dtd";
    protected static final String DEFAULT_WL51_EJB11_DTD_LOCATION = "/weblogic/ejb/deployment/xml/ejb-jar.dtd";
    protected static final String DEFAULT_WL60_51_DTD_LOCATION = "/weblogic/ejb20/dd/xml/weblogic510-ejb-jar.dtd";
    protected static final String DEFAULT_WL60_DTD_LOCATION = "/weblogic/ejb20/dd/xml/weblogic600-ejb-jar.dtd";
    protected static final String DEFAULT_WL60_EJB11_DTD_LOCATION = "/weblogic/ejb20/dd/xml/ejb11-jar.dtd";
    protected static final String DEFAULT_WL60_EJB20_DTD_LOCATION = "/weblogic/ejb20/dd/xml/ejb20-jar.dtd";
    protected static final String DEFAULT_WL70_DTD_LOCATION = "/weblogic/ejb20/dd/xml/weblogic700-ejb-jar.dtd";
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    public static final String PUBLICID_EJB11 = "-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN";
    public static final String PUBLICID_EJB20 = "-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 2.0//EN";
    public static final String PUBLICID_WEBLOGIC_EJB510 = "-//BEA Systems, Inc.//DTD WebLogic 5.1.0 EJB//EN";
    public static final String PUBLICID_WEBLOGIC_EJB600 = "-//BEA Systems, Inc.//DTD WebLogic 6.0.0 EJB//EN";
    public static final String PUBLICID_WEBLOGIC_EJB700 = "-//BEA Systems, Inc.//DTD WebLogic 7.0.0 EJB//EN";
    protected static final String WL_CMP_DD = "weblogic-cmp-rdbms-jar.xml";
    protected static final String WL_DD = "weblogic-ejb-jar.xml";
    private String ejb11DTD;
    private File outputDir;
    private String weblogicDTD;
    private String jarSuffix = ".jar";
    private boolean keepgenerated = false;
    private String ejbcClass = null;
    private String additionalArgs = "";
    private String additionalJvmArgs = "";
    private boolean keepGeneric = false;
    private String compiler = null;
    private boolean alwaysRebuild = true;
    private boolean noEJBC = false;
    private boolean newCMP = false;
    private Path wlClasspath = null;
    private List<Environment.Variable> sysprops = new Vector();
    private Integer jvmDebugLevel = null;

    static /* synthetic */ JarEntry lambda$isRebuildRequired$2(JarEntry jarEntry) {
        return jarEntry;
    }

    static /* synthetic */ JarEntry lambda$isRebuildRequired$3(JarEntry jarEntry, JarEntry jarEntry2) {
        return jarEntry2;
    }

    static /* synthetic */ JarEntry lambda$isRebuildRequired$4(JarEntry jarEntry) {
        return jarEntry;
    }

    static /* synthetic */ JarEntry lambda$isRebuildRequired$5(JarEntry jarEntry, JarEntry jarEntry2) {
        return jarEntry2;
    }

    public void addSysproperty(Environment.Variable variable) {
        this.sysprops.add(variable);
    }

    public Path createWLClasspath() {
        if (this.wlClasspath == null) {
            this.wlClasspath = new Path(getTask().getProject());
        }
        return this.wlClasspath.createPath();
    }

    public void setOutputDir(File file) {
        this.outputDir = file;
    }

    public void setWLClasspath(Path path) {
        this.wlClasspath = path;
    }

    public void setCompiler(String str) {
        this.compiler = str;
    }

    public void setRebuild(boolean z) {
        this.alwaysRebuild = z;
    }

    public void setJvmDebugLevel(Integer num) {
        this.jvmDebugLevel = num;
    }

    public Integer getJvmDebugLevel() {
        return this.jvmDebugLevel;
    }

    public void setSuffix(String str) {
        this.jarSuffix = str;
    }

    public void setKeepgeneric(boolean z) {
        this.keepGeneric = z;
    }

    public void setKeepgenerated(String str) {
        this.keepgenerated = Boolean.parseBoolean(str);
    }

    public void setArgs(String str) {
        this.additionalArgs = str;
    }

    public void setJvmargs(String str) {
        this.additionalJvmArgs = str;
    }

    public void setEjbcClass(String str) {
        this.ejbcClass = str;
    }

    public String getEjbcClass() {
        return this.ejbcClass;
    }

    public void setWeblogicdtd(String str) {
        setEJBdtd(str);
    }

    public void setWLdtd(String str) {
        this.weblogicDTD = str;
    }

    public void setEJBdtd(String str) {
        this.ejb11DTD = str;
    }

    public void setOldCMP(boolean z) {
        this.newCMP = !z;
    }

    public void setNewCMP(boolean z) {
        this.newCMP = z;
    }

    public void setNoEJBC(boolean z) {
        this.noEJBC = z;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void registerKnownDTDs(DescriptorHandler descriptorHandler) {
        descriptorHandler.registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN", DEFAULT_WL51_EJB11_DTD_LOCATION);
        descriptorHandler.registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN", DEFAULT_WL60_EJB11_DTD_LOCATION);
        descriptorHandler.registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN", this.ejb11DTD);
        descriptorHandler.registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 2.0//EN", DEFAULT_WL60_EJB20_DTD_LOCATION);
    }

    protected DescriptorHandler getWeblogicDescriptorHandler(final File file) {
        final DescriptorHandler descriptorHandler = new DescriptorHandler(getTask(), file) { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool.1
            @Override // org.apache.tools.ant.taskdefs.optional.ejb.DescriptorHandler
            protected void processElement() {
                if ("type-storage".equals(this.currentElement)) {
                    this.ejbFiles.put(this.currentText, new File(file, this.currentText.substring(9)));
                }
            }
        };
        descriptorHandler.registerDTD(PUBLICID_WEBLOGIC_EJB510, DEFAULT_WL51_DTD_LOCATION);
        descriptorHandler.registerDTD(PUBLICID_WEBLOGIC_EJB510, DEFAULT_WL60_51_DTD_LOCATION);
        descriptorHandler.registerDTD(PUBLICID_WEBLOGIC_EJB600, DEFAULT_WL60_DTD_LOCATION);
        descriptorHandler.registerDTD(PUBLICID_WEBLOGIC_EJB700, DEFAULT_WL70_DTD_LOCATION);
        descriptorHandler.registerDTD(PUBLICID_WEBLOGIC_EJB510, this.weblogicDTD);
        descriptorHandler.registerDTD(PUBLICID_WEBLOGIC_EJB600, this.weblogicDTD);
        getConfig().dtdLocations.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda7
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                EjbJar.DTDLocation dTDLocation = (EjbJar.DTDLocation) obj;
                descriptorHandler.registerDTD(dTDLocation.getPublicId(), dTDLocation.getLocation());
            }
        });
        return descriptorHandler;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void addVendorFiles(Hashtable<String, File> hashtable, String str) {
        File file = new File(getConfig().descriptorDir, str + WL_DD);
        if (file.exists()) {
            hashtable.put("META-INF/weblogic-ejb-jar.xml", file);
            if (!this.newCMP) {
                log("The old method for locating CMP files has been DEPRECATED.", 3);
                log("Please adjust your weblogic descriptor and set newCMP=\"true\" to use the new CMP descriptor inclusion mechanism. ", 3);
                File file2 = new File(getConfig().descriptorDir, str + WL_CMP_DD);
                if (file2.exists()) {
                    hashtable.put("META-INF/weblogic-cmp-rdbms-jar.xml", file2);
                    return;
                }
                return;
            }
            try {
                File file3 = hashtable.get("META-INF/ejb-jar.xml");
                SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
                sAXParserFactoryNewInstance.setValidating(true);
                SAXParser sAXParserNewSAXParser = sAXParserFactoryNewInstance.newSAXParser();
                DescriptorHandler weblogicDescriptorHandler = getWeblogicDescriptorHandler(file3.getParentFile());
                InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
                try {
                    sAXParserNewSAXParser.parse(new InputSource(inputStreamNewInputStream), weblogicDescriptorHandler);
                    if (inputStreamNewInputStream != null) {
                        inputStreamNewInputStream.close();
                    }
                    hashtable.putAll(weblogicDescriptorHandler.getFiles());
                    return;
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
            } catch (Exception e) {
                throw new BuildException("Exception while adding Vendor specific files: " + e.toString(), e);
            }
        }
        log("Unable to locate weblogic deployment descriptor. It was expected to be in " + file.getPath(), 1);
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    File getVendorOutputJarFile(String str) {
        return new File(getDestDir(), str + this.jarSuffix);
    }

    private void buildWeblogicJar(File file, File file2, String str) {
        if (this.noEJBC) {
            try {
                FILE_UTILS.copyFile(file, file2);
                if (this.keepgenerated) {
                    return;
                }
                file.delete();
                return;
            } catch (IOException e) {
                throw new BuildException("Unable to write EJB jar", e);
            }
        }
        String str2 = this.ejbcClass;
        try {
            final Java java = new Java(getTask());
            java.setTaskName("ejbc");
            java.createJvmarg().setLine(this.additionalJvmArgs);
            List<Environment.Variable> list = this.sysprops;
            Objects.requireNonNull(java);
            list.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda6
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    java.addSysproperty((Environment.Variable) obj);
                }
            });
            if (getJvmDebugLevel() != null) {
                java.createJvmarg().setLine(" -Dweblogic.StdoutSeverityLevel=" + this.jvmDebugLevel);
            }
            if (str2 == null) {
                if ("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN".equals(str)) {
                    str2 = COMPILER_EJB11;
                } else if ("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 2.0//EN".equals(str)) {
                    str2 = COMPILER_EJB20;
                } else {
                    log("Unrecognized publicId " + str + " - using EJB 1.1 compiler", 1);
                    str2 = COMPILER_EJB11;
                }
            }
            java.setClassname(str2);
            java.createArg().setLine(this.additionalArgs);
            if (this.keepgenerated) {
                java.createArg().setValue("-keepgenerated");
            }
            String str3 = this.compiler;
            if (str3 == null) {
                if (CompilerAdapterFactory.COMPILER_JIKES.equals(getTask().getProject().getProperty("build.compiler"))) {
                    java.createArg().setValue("-compiler");
                    java.createArg().setValue(CompilerAdapterFactory.COMPILER_JIKES);
                }
            } else if (!"default".equals(str3)) {
                java.createArg().setValue("-compiler");
                java.createArg().setLine(this.compiler);
            }
            Path combinedClasspath = getCombinedClasspath();
            if (this.wlClasspath != null && combinedClasspath != null && !combinedClasspath.toString().trim().isEmpty()) {
                java.createArg().setValue("-classpath");
                java.createArg().setPath(combinedClasspath);
            }
            java.createArg().setValue(file.getPath());
            if (this.outputDir == null) {
                java.createArg().setValue(file2.getPath());
            } else {
                java.createArg().setValue(this.outputDir.getPath());
            }
            Path combinedClasspath2 = this.wlClasspath;
            if (combinedClasspath2 == null) {
                combinedClasspath2 = getCombinedClasspath();
            }
            java.setFork(true);
            if (combinedClasspath2 != null) {
                java.setClasspath(combinedClasspath2);
            }
            log("Calling " + str2 + " for " + file.toString(), 3);
            if (java.executeJava() == 0) {
            } else {
                throw new BuildException("Ejbc reported an error");
            }
        } catch (Exception e2) {
            throw new BuildException("Exception while calling " + str2 + ". Details: " + e2.toString(), e2);
        }
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void writeJar(String str, File file, Hashtable<String, File> hashtable, String str2) throws BuildException {
        File vendorOutputJarFile = super.getVendorOutputJarFile(str);
        super.writeJar(str, vendorOutputJarFile, hashtable, str2);
        if (this.alwaysRebuild || isRebuildRequired(vendorOutputJarFile, file)) {
            buildWeblogicJar(vendorOutputJarFile, file, str2);
        }
        if (this.keepGeneric) {
            return;
        }
        log("deleting generic jar " + vendorOutputJarFile.toString(), 3);
        vendorOutputJarFile.delete();
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool, org.apache.tools.ant.taskdefs.optional.ejb.EJBDeploymentTool
    public void validateConfigured() throws BuildException {
        super.validateConfigured();
    }

    /* JADX WARN: Code duplicated, block: B:136:0x033e  */
    /* JADX WARN: Code duplicated, block: B:140:0x032b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:162:? A[SYNTHETIC] */
    /* JADX WARN: Not initialized variable reg: 16, insn: 0x031c: MOVE (r0 I:??[OBJECT, ARRAY]) = (r16 I:??[OBJECT, ARRAY]), block:B:127:0x031b */
    /* JADX WARN: Not initialized variable reg: 6, insn: 0x031e: MOVE (r16 I:??[OBJECT, ARRAY]) = (r6 I:??[OBJECT, ARRAY]), block:B:127:0x031b */
    protected boolean isRebuildRequired(File file, File file2) throws Throwable {
        Throwable th;
        File file3;
        JarFile jarFile;
        ClassLoader classLoaderFromJar;
        JarFile jarFile2;
        JarOutputStream jarOutputStream;
        File file4;
        JarOutputStream jarOutputStream2;
        JarOutputStream jarOutputStream3;
        File file5;
        boolean z;
        JarFile jarFile3;
        JarFile jarFile4;
        File file6;
        JarOutputStream jarOutputStream4;
        InputStream inputStream;
        try {
            try {
                int i = 3;
                log("Checking if weblogic Jar needs to be rebuilt for jar " + file2.getName(), 3);
                if (file.exists() && file.isFile() && file2.exists() && file2.isFile()) {
                    jarFile = new JarFile(file);
                    try {
                        jarFile2 = new JarFile(file2);
                        try {
                            HashMap map = new HashMap();
                            Map map2 = (Map) jarFile.stream().collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda0
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return ((JarEntry) obj).getName().replace('\\', FastIgnoreRule.PATH_SEPARATOR);
                                }
                            }, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda1
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return WeblogicDeploymentTool.lambda$isRebuildRequired$2((JarEntry) obj);
                                }
                            }, new BinaryOperator() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda2
                                @Override // java.util.function.BiFunction
                                public final Object apply(Object obj, Object obj2) {
                                    return WeblogicDeploymentTool.lambda$isRebuildRequired$3((JarEntry) obj, (JarEntry) obj2);
                                }
                            }));
                            Map map3 = (Map) jarFile2.stream().collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda3
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return ((JarEntry) obj).getName();
                                }
                            }, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda4
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return WeblogicDeploymentTool.lambda$isRebuildRequired$4((JarEntry) obj);
                                }
                            }, new BinaryOperator() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WeblogicDeploymentTool$$ExternalSyntheticLambda5
                                @Override // java.util.function.BiFunction
                                public final Object apply(Object obj, Object obj2) {
                                    return WeblogicDeploymentTool.lambda$isRebuildRequired$5((JarEntry) obj, (JarEntry) obj2);
                                }
                            }));
                            classLoaderFromJar = getClassLoaderFromJar(file);
                            try {
                                Iterator it = map2.keySet().iterator();
                                while (true) {
                                    if (!it.hasNext()) {
                                        z = false;
                                        break;
                                    }
                                    String str = (String) it.next();
                                    if (!map3.containsKey(str)) {
                                        log("File " + str + " not present in weblogic jar", i);
                                    } else {
                                        JarEntry jarEntry = (JarEntry) map2.get(str);
                                        JarEntry jarEntry2 = (JarEntry) map3.get(str);
                                        if (jarEntry.getCrc() != jarEntry2.getCrc() || jarEntry.getSize() != jarEntry2.getSize()) {
                                            if (jarEntry.getName().endsWith(".class")) {
                                                String strReplace = jarEntry.getName().replace(File.separatorChar, ClassUtils.PACKAGE_SEPARATOR_CHAR).replace(FastIgnoreRule.PATH_SEPARATOR, ClassUtils.PACKAGE_SEPARATOR_CHAR);
                                                Class<?> clsLoadClass = classLoaderFromJar.loadClass(strReplace.substring(0, strReplace.lastIndexOf(".class")));
                                                if (clsLoadClass.isInterface()) {
                                                    log("Interface " + clsLoadClass.getName() + " has changed", 3);
                                                } else {
                                                    map.put(str, jarEntry);
                                                }
                                            } else if (!jarEntry.getName().equals("META-INF/MANIFEST.MF")) {
                                                log("Non class file " + jarEntry.getName() + " has changed", 3);
                                            }
                                        }
                                        i = 3;
                                    }
                                    z = true;
                                    break;
                                }
                                if (!z) {
                                    log("No rebuild needed - updating jar", 3);
                                    file6 = new File(file2.getAbsolutePath() + ".temp");
                                    try {
                                        if (file6.exists()) {
                                            file6.delete();
                                        }
                                        JarOutputStream jarOutputStream5 = new JarOutputStream(Files.newOutputStream(file6.toPath(), new OpenOption[0]));
                                        try {
                                            jarOutputStream5.setLevel(0);
                                            for (JarEntry jarEntry3 : map3.values()) {
                                                if (jarEntry3.getCompressedSize() == -1 || jarEntry3.getCompressedSize() == jarEntry3.getSize()) {
                                                    jarOutputStream5.setLevel(0);
                                                } else {
                                                    jarOutputStream5.setLevel(9);
                                                }
                                                if (map.containsKey(jarEntry3.getName())) {
                                                    log("Updating Bean class from generic Jar " + jarEntry3.getName(), 3);
                                                    jarEntry3 = (JarEntry) map.get(jarEntry3.getName());
                                                    inputStream = jarFile.getInputStream(jarEntry3);
                                                } else {
                                                    inputStream = jarFile2.getInputStream(jarEntry3);
                                                }
                                                jarOutputStream5.putNextEntry(new JarEntry(jarEntry3.getName()));
                                                byte[] bArr = new byte[1024];
                                                while (true) {
                                                    int i2 = inputStream.read(bArr);
                                                    if (i2 != -1) {
                                                        jarOutputStream5.write(bArr, 0, i2);
                                                    }
                                                }
                                                inputStream.close();
                                            }
                                            jarOutputStream4 = jarOutputStream5;
                                        } catch (IOException e) {
                                            e = e;
                                            throw new BuildException("IOException while processing ejb-jar file . Details: " + e.getMessage(), e);
                                        } catch (ClassNotFoundException e2) {
                                            e = e2;
                                            throw new BuildException("ClassNotFoundException while processing ejb-jar file. Details: " + e.getMessage(), e);
                                        } catch (Throwable th2) {
                                            th = th2;
                                            jarOutputStream = jarOutputStream5;
                                            th = th;
                                            file3 = file6;
                                            jarFile = jarFile;
                                            FileUtils.close(jarFile);
                                            FileUtils.close(jarFile2);
                                            FileUtils.close((OutputStream) jarOutputStream);
                                            if (jarOutputStream != null) {
                                                try {
                                                    FILE_UTILS.rename(file3, file2);
                                                } catch (IOException e3) {
                                                    log(e3.getMessage(), 1);
                                                }
                                            }
                                            if (classLoaderFromJar instanceof AntClassLoader) {
                                                ((AntClassLoader) classLoaderFromJar).cleanup();
                                                throw th;
                                            }
                                            throw th;
                                        }
                                    } catch (IOException e4) {
                                        e = e4;
                                    } catch (ClassNotFoundException e5) {
                                        e = e5;
                                    } catch (Throwable th3) {
                                        th = th3;
                                        jarOutputStream = null;
                                    }
                                } else {
                                    log("Weblogic Jar rebuild needed due to changed interface or XML", 3);
                                    file6 = null;
                                    jarOutputStream4 = null;
                                }
                                jarOutputStream3 = jarOutputStream4;
                                jarFile4 = jarFile2;
                                File file7 = file6;
                                jarFile3 = jarFile;
                                file5 = file7;
                            } catch (IOException e6) {
                                e = e6;
                                throw new BuildException("IOException while processing ejb-jar file . Details: " + e.getMessage(), e);
                            } catch (ClassNotFoundException e7) {
                                e = e7;
                                throw new BuildException("ClassNotFoundException while processing ejb-jar file. Details: " + e.getMessage(), e);
                            } catch (Throwable th4) {
                                th = th4;
                                jarOutputStream = null;
                                th = th;
                                file3 = null;
                                FileUtils.close(jarFile);
                                FileUtils.close(jarFile2);
                                FileUtils.close((OutputStream) jarOutputStream);
                                if (jarOutputStream != null) {
                                    FILE_UTILS.rename(file3, file2);
                                }
                                if (classLoaderFromJar instanceof AntClassLoader) {
                                    ((AntClassLoader) classLoaderFromJar).cleanup();
                                    throw th;
                                }
                                throw th;
                            }
                        } catch (IOException e8) {
                            e = e8;
                        } catch (ClassNotFoundException e9) {
                            e = e9;
                        } catch (Throwable th5) {
                            th = th5;
                            classLoaderFromJar = null;
                        }
                    } catch (IOException e10) {
                        e = e10;
                        throw new BuildException("IOException while processing ejb-jar file . Details: " + e.getMessage(), e);
                    } catch (ClassNotFoundException e11) {
                        e = e11;
                        throw new BuildException("ClassNotFoundException while processing ejb-jar file. Details: " + e.getMessage(), e);
                    } catch (Throwable th6) {
                        th = th6;
                        classLoaderFromJar = null;
                        jarFile2 = null;
                    }
                } else {
                    jarOutputStream3 = null;
                    file5 = null;
                    z = true;
                    jarFile3 = null;
                    classLoaderFromJar = null;
                    jarFile4 = null;
                }
                FileUtils.close(jarFile3);
                FileUtils.close(jarFile4);
                FileUtils.close((OutputStream) jarOutputStream3);
                if (jarOutputStream3 != null) {
                    try {
                        FILE_UTILS.rename(file5, file2);
                    } catch (IOException e12) {
                        log(e12.getMessage(), 1);
                        z = true;
                    }
                }
                if (classLoaderFromJar instanceof AntClassLoader) {
                    ((AntClassLoader) classLoaderFromJar).cleanup();
                }
                return z;
            } catch (Throwable th7) {
                th = th7;
                file3 = file4;
                jarOutputStream = jarOutputStream2;
            }
        } catch (IOException e13) {
            e = e13;
        } catch (ClassNotFoundException e14) {
            e = e14;
        } catch (Throwable th8) {
            th = th8;
            file3 = null;
            jarFile = null;
            classLoaderFromJar = null;
            jarFile2 = null;
            jarOutputStream = null;
        }
    }

    protected ClassLoader getClassLoaderFromJar(File file) throws IOException {
        Path path = new Path(getTask().getProject());
        path.setLocation(file);
        Path combinedClasspath = getCombinedClasspath();
        if (combinedClasspath != null) {
            path.append(combinedClasspath);
        }
        return getTask().getProject().createClassLoader(path);
    }
}
