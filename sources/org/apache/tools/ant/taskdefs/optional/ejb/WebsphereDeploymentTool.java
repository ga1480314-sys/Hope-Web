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
import java.util.Map;
import java.util.function.BinaryOperator;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.jar.JarOutputStream;
import java.util.stream.Collectors;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.launch.Launcher;
import org.apache.tools.ant.taskdefs.Java;
import org.apache.tools.ant.types.Environment;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class WebsphereDeploymentTool extends GenericDeploymentTool {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    public static final String PUBLICID_EJB11 = "-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN";
    public static final String PUBLICID_EJB20 = "-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 2.0//EN";
    protected static final String SCHEMA_DIR = "Schema/";
    protected static final String WAS_BND = "ibm-ejb-jar-bnd.xmi";
    protected static final String WAS_CMP_MAP = "Map.mapxmi";
    protected static final String WAS_CMP_SCHEMA = "Schema.dbxmi";
    protected static final String WAS_EXT = "ibm-ejb-jar-ext.xmi";
    private boolean codegen;
    private String dbName;
    private String dbSchema;
    private String dbVendor;
    private String ejb11DTD;
    private boolean noinform;
    private boolean novalidate;
    private boolean nowarn;
    private String rmicOptions;
    private boolean trace;
    private boolean use35MappingRules;
    private File websphereHome;
    private String jarSuffix = ".jar";
    private boolean keepGeneric = false;
    private boolean alwaysRebuild = true;
    private boolean ejbdeploy = true;
    private boolean newCMP = false;
    private Path wasClasspath = null;
    private boolean quiet = true;
    private String tempdir = "_ejbdeploy_temp";

    static /* synthetic */ JarEntry lambda$isRebuildRequired$3(JarEntry jarEntry) {
        return jarEntry;
    }

    static /* synthetic */ JarEntry lambda$isRebuildRequired$4(JarEntry jarEntry, JarEntry jarEntry2) {
        return jarEntry2;
    }

    static /* synthetic */ JarEntry lambda$isRebuildRequired$5(JarEntry jarEntry) {
        return jarEntry;
    }

    static /* synthetic */ JarEntry lambda$isRebuildRequired$6(JarEntry jarEntry, JarEntry jarEntry2) {
        return jarEntry2;
    }

    public Path createWASClasspath() {
        if (this.wasClasspath == null) {
            this.wasClasspath = new Path(getTask().getProject());
        }
        return this.wasClasspath.createPath();
    }

    public void setWASClasspath(Path path) {
        this.wasClasspath = path;
    }

    public void setDbvendor(String str) {
        this.dbVendor = str;
    }

    public void setDbname(String str) {
        this.dbName = str;
    }

    public void setDbschema(String str) {
        this.dbSchema = str;
    }

    public void setCodegen(boolean z) {
        this.codegen = z;
    }

    public void setQuiet(boolean z) {
        this.quiet = z;
    }

    public void setNovalidate(boolean z) {
        this.novalidate = z;
    }

    public void setNowarn(boolean z) {
        this.nowarn = z;
    }

    public void setNoinform(boolean z) {
        this.noinform = z;
    }

    public void setTrace(boolean z) {
        this.trace = z;
    }

    public void setRmicoptions(String str) {
        this.rmicOptions = str;
    }

    public void setUse35(boolean z) {
        this.use35MappingRules = z;
    }

    public void setRebuild(boolean z) {
        this.alwaysRebuild = z;
    }

    public void setSuffix(String str) {
        this.jarSuffix = str;
    }

    public void setKeepgeneric(boolean z) {
        this.keepGeneric = z;
    }

    public void setEjbdeploy(boolean z) {
        this.ejbdeploy = z;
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

    public void setTempdir(String str) {
        this.tempdir = str;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected DescriptorHandler getDescriptorHandler(File file) {
        final DescriptorHandler descriptorHandler = new DescriptorHandler(getTask(), file);
        descriptorHandler.registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN", this.ejb11DTD);
        getConfig().dtdLocations.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda6
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                EjbJar.DTDLocation dTDLocation = (EjbJar.DTDLocation) obj;
                descriptorHandler.registerDTD(dTDLocation.getPublicId(), dTDLocation.getLocation());
            }
        });
        return descriptorHandler;
    }

    protected DescriptorHandler getWebsphereDescriptorHandler(File file) {
        final DescriptorHandler descriptorHandler = new DescriptorHandler(getTask(), file) { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool.1
            @Override // org.apache.tools.ant.taskdefs.optional.ejb.DescriptorHandler
            protected void processElement() {
            }
        };
        getConfig().dtdLocations.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda7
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
        if (usingBaseJarName()) {
            str = "";
        }
        String str2 = this.dbVendor != null ? this.dbVendor + "-" : "";
        File file = new File(getConfig().descriptorDir, str + WAS_EXT);
        if (file.exists()) {
            hashtable.put("META-INF/ibm-ejb-jar-ext.xmi", file);
        } else {
            log("Unable to locate websphere extensions. It was expected to be in " + file.getPath(), 3);
        }
        File file2 = new File(getConfig().descriptorDir, str + WAS_BND);
        if (file2.exists()) {
            hashtable.put("META-INF/ibm-ejb-jar-bnd.xmi", file2);
        } else {
            log("Unable to locate websphere bindings. It was expected to be in " + file2.getPath(), 3);
        }
        if (!this.newCMP) {
            log("The old method for locating CMP files has been DEPRECATED.", 3);
            log("Please adjust your websphere descriptor and set newCMP=\"true\" to use the new CMP descriptor inclusion mechanism. ", 3);
            return;
        }
        try {
            File file3 = new File(getConfig().descriptorDir, str + str2 + WAS_CMP_MAP);
            if (file3.exists()) {
                hashtable.put("META-INF/Map.mapxmi", file3);
            } else {
                log("Unable to locate the websphere Map: " + file3.getPath(), 3);
            }
            File file4 = new File(getConfig().descriptorDir, str + str2 + WAS_CMP_SCHEMA);
            if (file4.exists()) {
                hashtable.put("META-INF/Schema/Schema.dbxmi", file4);
            } else {
                log("Unable to locate the websphere Schema: " + file4.getPath(), 3);
            }
        } catch (Exception e) {
            throw new BuildException("Exception while adding Vendor specific files: " + e.toString(), e);
        }
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    File getVendorOutputJarFile(String str) {
        return new File(getDestDir(), str + this.jarSuffix);
    }

    protected String getOptions() {
        StringBuilder sb = new StringBuilder();
        if (this.dbVendor != null) {
            sb.append(" -dbvendor ").append(this.dbVendor);
        }
        if (this.dbName != null) {
            sb.append(" -dbname \"").append(this.dbName).append("\"");
        }
        if (this.dbSchema != null) {
            sb.append(" -dbschema \"").append(this.dbSchema).append("\"");
        }
        if (this.codegen) {
            sb.append(" -codegen");
        }
        if (this.quiet) {
            sb.append(" -quiet");
        }
        if (this.novalidate) {
            sb.append(" -novalidate");
        }
        if (this.nowarn) {
            sb.append(" -nowarn");
        }
        if (this.noinform) {
            sb.append(" -noinform");
        }
        if (this.trace) {
            sb.append(" -trace");
        }
        if (this.use35MappingRules) {
            sb.append(" -35");
        }
        if (this.rmicOptions != null) {
            sb.append(" -rmic \"").append(this.rmicOptions).append("\"");
        }
        return sb.toString();
    }

    private void buildWebsphereJar(File file, File file2) {
        try {
            if (this.ejbdeploy) {
                Java java = new Java(getTask());
                java.createJvmarg().setValue("-Xms64m");
                java.createJvmarg().setValue("-Xmx128m");
                Environment.Variable variable = new Environment.Variable();
                variable.setKey("websphere.lib.dir");
                variable.setValue(new File(this.websphereHome, Launcher.ANT_PRIVATELIB).getAbsolutePath());
                java.addSysproperty(variable);
                java.setDir(this.websphereHome);
                java.setTaskName("ejbdeploy");
                java.setClassname("com.ibm.etools.ejbdeploy.EJBDeploy");
                java.createArg().setValue(file.getPath());
                java.createArg().setValue(this.tempdir);
                java.createArg().setValue(file2.getPath());
                java.createArg().setLine(getOptions());
                if (getCombinedClasspath() != null && !getCombinedClasspath().toString().isEmpty()) {
                    java.createArg().setValue("-cp");
                    java.createArg().setValue(getCombinedClasspath().toString());
                }
                Path combinedClasspath = this.wasClasspath;
                if (combinedClasspath == null) {
                    combinedClasspath = getCombinedClasspath();
                }
                java.setFork(true);
                if (combinedClasspath != null) {
                    java.setClasspath(combinedClasspath);
                }
                log("Calling websphere.ejbdeploy for " + file.toString(), 3);
                java.execute();
            }
        } catch (Exception e) {
            throw new BuildException("Exception while calling ejbdeploy. Details: " + e.toString(), e);
        }
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void writeJar(String str, File file, Hashtable<String, File> hashtable, String str2) throws BuildException {
        if (this.ejbdeploy) {
            File vendorOutputJarFile = super.getVendorOutputJarFile(str);
            super.writeJar(str, vendorOutputJarFile, hashtable, str2);
            if (this.alwaysRebuild || isRebuildRequired(vendorOutputJarFile, file)) {
                buildWebsphereJar(vendorOutputJarFile, file);
            }
            if (this.keepGeneric) {
                return;
            }
            log("deleting generic jar " + vendorOutputJarFile.toString(), 3);
            vendorOutputJarFile.delete();
            return;
        }
        super.writeJar(str, file, hashtable, str2);
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool, org.apache.tools.ant.taskdefs.optional.ejb.EJBDeploymentTool
    public void validateConfigured() throws BuildException {
        super.validateConfigured();
        if (this.ejbdeploy) {
            String property = getTask().getProject().getProperty("websphere.home");
            if (property == null) {
                throw new BuildException("The 'websphere.home' property must be set when 'ejbdeploy=true'");
            }
            this.websphereHome = getTask().getProject().resolveFile(property);
        }
    }

    /* JADX WARN: Code duplicated, block: B:136:0x0338  */
    /* JADX WARN: Code duplicated, block: B:140:0x0325 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x0162 A[Catch: all -> 0x026b, IOException -> 0x026e, ClassNotFoundException -> 0x0273, TRY_LEAVE, TryCatch #14 {IOException -> 0x026e, ClassNotFoundException -> 0x0273, all -> 0x026b, blocks: (B:14:0x007f, B:15:0x008c, B:17:0x0092, B:19:0x009e, B:38:0x0162, B:79:0x0257, B:21:0x00bd, B:23:0x00d5, B:25:0x00e1, B:28:0x00ed, B:30:0x010c, B:31:0x012c, B:33:0x0132, B:35:0x013e), top: B:145:0x007f }] */
    /* JADX WARN: Code duplicated, block: B:41:0x018a A[Catch: all -> 0x023e, IOException -> 0x0249, ClassNotFoundException -> 0x0250, TryCatch #11 {IOException -> 0x0249, ClassNotFoundException -> 0x0250, all -> 0x023e, blocks: (B:39:0x0184, B:41:0x018a, B:42:0x018d), top: B:149:0x0184 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x01ae A[Catch: all -> 0x0232, IOException -> 0x0236, ClassNotFoundException -> 0x023a, TryCatch #15 {IOException -> 0x0236, ClassNotFoundException -> 0x023a, all -> 0x0232, blocks: (B:43:0x019d, B:44:0x01a8, B:46:0x01ae, B:48:0x01be, B:51:0x01cb, B:53:0x01d5, B:55:0x01df, B:57:0x020d, B:58:0x021d, B:60:0x0224, B:61:0x0229, B:56:0x0209, B:52:0x01d1), top: B:143:0x019d }] */
    /* JADX WARN: Code duplicated, block: B:48:0x01be A[Catch: all -> 0x0232, IOException -> 0x0236, ClassNotFoundException -> 0x023a, TryCatch #15 {IOException -> 0x0236, ClassNotFoundException -> 0x023a, all -> 0x0232, blocks: (B:43:0x019d, B:44:0x01a8, B:46:0x01ae, B:48:0x01be, B:51:0x01cb, B:53:0x01d5, B:55:0x01df, B:57:0x020d, B:58:0x021d, B:60:0x0224, B:61:0x0229, B:56:0x0209, B:52:0x01d1), top: B:143:0x019d }] */
    /* JADX WARN: Code duplicated, block: B:52:0x01d1 A[Catch: all -> 0x0232, IOException -> 0x0236, ClassNotFoundException -> 0x023a, TryCatch #15 {IOException -> 0x0236, ClassNotFoundException -> 0x023a, all -> 0x0232, blocks: (B:43:0x019d, B:44:0x01a8, B:46:0x01ae, B:48:0x01be, B:51:0x01cb, B:53:0x01d5, B:55:0x01df, B:57:0x020d, B:58:0x021d, B:60:0x0224, B:61:0x0229, B:56:0x0209, B:52:0x01d1), top: B:143:0x019d }] */
    /* JADX WARN: Code duplicated, block: B:55:0x01df A[Catch: all -> 0x0232, IOException -> 0x0236, ClassNotFoundException -> 0x023a, TryCatch #15 {IOException -> 0x0236, ClassNotFoundException -> 0x023a, all -> 0x0232, blocks: (B:43:0x019d, B:44:0x01a8, B:46:0x01ae, B:48:0x01be, B:51:0x01cb, B:53:0x01d5, B:55:0x01df, B:57:0x020d, B:58:0x021d, B:60:0x0224, B:61:0x0229, B:56:0x0209, B:52:0x01d1), top: B:143:0x019d }] */
    /* JADX WARN: Code duplicated, block: B:56:0x0209 A[Catch: all -> 0x0232, IOException -> 0x0236, ClassNotFoundException -> 0x023a, TryCatch #15 {IOException -> 0x0236, ClassNotFoundException -> 0x023a, all -> 0x0232, blocks: (B:43:0x019d, B:44:0x01a8, B:46:0x01ae, B:48:0x01be, B:51:0x01cb, B:53:0x01d5, B:55:0x01df, B:57:0x020d, B:58:0x021d, B:60:0x0224, B:61:0x0229, B:56:0x0209, B:52:0x01d1), top: B:143:0x019d }] */
    /* JADX WARN: Code duplicated, block: B:60:0x0224 A[Catch: all -> 0x0232, IOException -> 0x0236, ClassNotFoundException -> 0x023a, LOOP:2: B:58:0x021d->B:60:0x0224, LOOP_END, TryCatch #15 {IOException -> 0x0236, ClassNotFoundException -> 0x023a, all -> 0x0232, blocks: (B:43:0x019d, B:44:0x01a8, B:46:0x01ae, B:48:0x01be, B:51:0x01cb, B:53:0x01d5, B:55:0x01df, B:57:0x020d, B:58:0x021d, B:60:0x0224, B:61:0x0229, B:56:0x0209, B:52:0x01d1), top: B:143:0x019d }] */
    /* JADX WARN: Code duplicated, block: B:79:0x0257 A[Catch: all -> 0x026b, IOException -> 0x026e, ClassNotFoundException -> 0x0273, TRY_ENTER, TRY_LEAVE, TryCatch #14 {IOException -> 0x026e, ClassNotFoundException -> 0x0273, all -> 0x026b, blocks: (B:14:0x007f, B:15:0x008c, B:17:0x0092, B:19:0x009e, B:38:0x0162, B:79:0x0257, B:21:0x00bd, B:23:0x00d5, B:25:0x00e1, B:28:0x00ed, B:30:0x010c, B:31:0x012c, B:33:0x0132, B:35:0x013e), top: B:145:0x007f }] */
    /* JADX WARN: Not initialized variable reg: 16, insn: 0x0316: MOVE (r0 I:??[OBJECT, ARRAY]) = (r16 I:??[OBJECT, ARRAY]), block:B:127:0x0315 */
    /* JADX WARN: Not initialized variable reg: 6, insn: 0x0318: MOVE (r16 I:??[OBJECT, ARRAY]) = (r6 I:??[OBJECT, ARRAY]), block:B:127:0x0315 */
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
        JarOutputStream jarOutputStream5;
        InputStream inputStream;
        byte[] bArr;
        int i;
        try {
            try {
                int i2 = 3;
                log("Checking if websphere Jar needs to be rebuilt for jar " + file2.getName(), 3);
                if (file.exists() && file.isFile() && file2.exists() && file2.isFile()) {
                    jarFile = new JarFile(file);
                    try {
                        jarFile2 = new JarFile(file2);
                        try {
                            Map map = (Map) jarFile.stream().collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda0
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return ((JarEntry) obj).getName().replace('\\', FastIgnoreRule.PATH_SEPARATOR);
                                }
                            }, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda1
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return WebsphereDeploymentTool.lambda$isRebuildRequired$3((JarEntry) obj);
                                }
                            }, new BinaryOperator() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda2
                                @Override // java.util.function.BiFunction
                                public final Object apply(Object obj, Object obj2) {
                                    return WebsphereDeploymentTool.lambda$isRebuildRequired$4((JarEntry) obj, (JarEntry) obj2);
                                }
                            }));
                            Map map2 = (Map) jarFile2.stream().collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda3
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return ((JarEntry) obj).getName();
                                }
                            }, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda4
                                @Override // java.util.function.Function
                                public final Object apply(Object obj) {
                                    return WebsphereDeploymentTool.lambda$isRebuildRequired$5((JarEntry) obj);
                                }
                            }, new BinaryOperator() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.WebsphereDeploymentTool$$ExternalSyntheticLambda5
                                @Override // java.util.function.BiFunction
                                public final Object apply(Object obj, Object obj2) {
                                    return WebsphereDeploymentTool.lambda$isRebuildRequired$6((JarEntry) obj, (JarEntry) obj2);
                                }
                            }));
                            classLoaderFromJar = getClassLoaderFromJar(file);
                            try {
                                HashMap map3 = new HashMap();
                                Iterator it = map.keySet().iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        String str = (String) it.next();
                                        if (!map2.containsKey(str)) {
                                            log("File " + str + " not present in websphere jar", i2);
                                        } else {
                                            JarEntry jarEntry = (JarEntry) map.get(str);
                                            JarEntry jarEntry2 = (JarEntry) map2.get(str);
                                            if (jarEntry.getCrc() != jarEntry2.getCrc() || jarEntry.getSize() != jarEntry2.getSize()) {
                                                if (jarEntry.getName().endsWith(".class")) {
                                                    String strReplace = jarEntry.getName().replace(File.separatorChar, ClassUtils.PACKAGE_SEPARATOR_CHAR);
                                                    Class<?> clsLoadClass = classLoaderFromJar.loadClass(strReplace.substring(0, strReplace.lastIndexOf(".class")));
                                                    if (clsLoadClass.isInterface()) {
                                                        log("Interface " + clsLoadClass.getName() + " has changed", 3);
                                                    } else {
                                                        map3.put(str, jarEntry);
                                                    }
                                                } else {
                                                    if (!jarEntry.getName().equals("META-INF/MANIFEST.MF")) {
                                                        log("Non class file " + jarEntry.getName() + " has changed", 3);
                                                    }
                                                    if (!z) {
                                                        log("No rebuild needed - updating jar", 3);
                                                        file6 = new File(file2.getAbsolutePath() + ".temp");
                                                        try {
                                                            if (file6.exists()) {
                                                                file6.delete();
                                                            }
                                                            jarOutputStream5 = new JarOutputStream(Files.newOutputStream(file6.toPath(), new OpenOption[0]));
                                                            try {
                                                                jarOutputStream5.setLevel(0);
                                                                for (JarEntry jarEntry3 : map2.values()) {
                                                                    if (jarEntry3.getCompressedSize() != -1 || jarEntry3.getCompressedSize() == jarEntry3.getSize()) {
                                                                        jarOutputStream5.setLevel(0);
                                                                    } else {
                                                                        jarOutputStream5.setLevel(9);
                                                                    }
                                                                    if (map3.containsKey(jarEntry3.getName())) {
                                                                        log("Updating Bean class from generic Jar " + jarEntry3.getName(), 3);
                                                                        jarEntry3 = (JarEntry) map3.get(jarEntry3.getName());
                                                                        inputStream = jarFile.getInputStream(jarEntry3);
                                                                    } else {
                                                                        inputStream = jarFile2.getInputStream(jarEntry3);
                                                                    }
                                                                    jarOutputStream5.putNextEntry(new JarEntry(jarEntry3.getName()));
                                                                    bArr = new byte[1024];
                                                                    while (true) {
                                                                        i = inputStream.read(bArr);
                                                                        if (i != -1) {
                                                                            jarOutputStream5.write(bArr, 0, i);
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
                                                        log("websphere Jar rebuild needed due to changed interface or XML", 3);
                                                        file6 = null;
                                                        jarOutputStream4 = null;
                                                    }
                                                    jarOutputStream3 = jarOutputStream4;
                                                    jarFile4 = jarFile2;
                                                    File file7 = file6;
                                                    jarFile3 = jarFile;
                                                    file5 = file7;
                                                }
                                            }
                                            i2 = 3;
                                        }
                                        z = true;
                                        if (!z) {
                                            log("No rebuild needed - updating jar", 3);
                                            file6 = new File(file2.getAbsolutePath() + ".temp");
                                            if (file6.exists()) {
                                                file6.delete();
                                            }
                                            jarOutputStream5 = new JarOutputStream(Files.newOutputStream(file6.toPath(), new OpenOption[0]));
                                            jarOutputStream5.setLevel(0);
                                            while (r0.hasNext()) {
                                                if (jarEntry3.getCompressedSize() != -1) {
                                                    jarOutputStream5.setLevel(0);
                                                } else {
                                                    jarOutputStream5.setLevel(0);
                                                }
                                                if (map3.containsKey(jarEntry3.getName())) {
                                                    log("Updating Bean class from generic Jar " + jarEntry3.getName(), 3);
                                                    jarEntry3 = (JarEntry) map3.get(jarEntry3.getName());
                                                    inputStream = jarFile.getInputStream(jarEntry3);
                                                } else {
                                                    inputStream = jarFile2.getInputStream(jarEntry3);
                                                }
                                                jarOutputStream5.putNextEntry(new JarEntry(jarEntry3.getName()));
                                                bArr = new byte[1024];
                                                while (true) {
                                                    i = inputStream.read(bArr);
                                                    if (i != -1) {
                                                        jarOutputStream5.write(bArr, 0, i);
                                                    }
                                                }
                                                inputStream.close();
                                            }
                                            jarOutputStream4 = jarOutputStream5;
                                        } else {
                                            log("websphere Jar rebuild needed due to changed interface or XML", 3);
                                            file6 = null;
                                            jarOutputStream4 = null;
                                        }
                                        jarOutputStream3 = jarOutputStream4;
                                        jarFile4 = jarFile2;
                                        File file8 = file6;
                                        jarFile3 = jarFile;
                                        file5 = file8;
                                    }
                                    z = false;
                                    if (!z) {
                                        log("No rebuild needed - updating jar", 3);
                                        file6 = new File(file2.getAbsolutePath() + ".temp");
                                        if (file6.exists()) {
                                            file6.delete();
                                        }
                                        jarOutputStream5 = new JarOutputStream(Files.newOutputStream(file6.toPath(), new OpenOption[0]));
                                        jarOutputStream5.setLevel(0);
                                        while (r0.hasNext()) {
                                            if (jarEntry3.getCompressedSize() != -1) {
                                                jarOutputStream5.setLevel(0);
                                            } else {
                                                jarOutputStream5.setLevel(0);
                                            }
                                            if (map3.containsKey(jarEntry3.getName())) {
                                                log("Updating Bean class from generic Jar " + jarEntry3.getName(), 3);
                                                jarEntry3 = (JarEntry) map3.get(jarEntry3.getName());
                                                inputStream = jarFile.getInputStream(jarEntry3);
                                            } else {
                                                inputStream = jarFile2.getInputStream(jarEntry3);
                                            }
                                            jarOutputStream5.putNextEntry(new JarEntry(jarEntry3.getName()));
                                            bArr = new byte[1024];
                                            while (true) {
                                                i = inputStream.read(bArr);
                                                if (i != -1) {
                                                    jarOutputStream5.write(bArr, 0, i);
                                                }
                                            }
                                            inputStream.close();
                                        }
                                        jarOutputStream4 = jarOutputStream5;
                                    } else {
                                        log("websphere Jar rebuild needed due to changed interface or XML", 3);
                                        file6 = null;
                                        jarOutputStream4 = null;
                                    }
                                    jarOutputStream3 = jarOutputStream4;
                                    jarFile4 = jarFile2;
                                    File file9 = file6;
                                    jarFile3 = jarFile;
                                    file5 = file9;
                                }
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
