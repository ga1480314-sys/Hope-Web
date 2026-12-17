package org.apache.tools.ant.taskdefs.optional.ejb;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.attribute.FileAttribute;
import java.util.Arrays;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import javax.xml.parsers.SAXParser;
import org.apache.commons.text.lookup.StringLookupFactory;
import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.launch.Launcher;
import org.apache.tools.ant.taskdefs.Java;
import org.apache.tools.ant.taskdefs.optional.sos.SOSCmd;
import org.apache.tools.ant.types.Path;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class JonasDeploymentTool extends GenericDeploymentTool {
    protected static final String DAVID_ORB = "DAVID";
    protected static final String EJB_JAR_1_1_DTD = "ejb-jar_1_1.dtd";
    protected static final String EJB_JAR_1_1_PUBLIC_ID = "-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN";
    protected static final String EJB_JAR_2_0_DTD = "ejb-jar_2_0.dtd";
    protected static final String EJB_JAR_2_0_PUBLIC_ID = "-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 2.0//EN";
    protected static final String GENIC_CLASS = "org.objectweb.jonas_ejb.genic.GenIC";
    protected static final String JEREMIE_ORB = "JEREMIE";
    protected static final String JONAS_DD = "jonas-ejb-jar.xml";
    protected static final String JONAS_EJB_JAR_2_4_DTD = "jonas-ejb-jar_2_4.dtd";
    protected static final String JONAS_EJB_JAR_2_4_PUBLIC_ID = "-//ObjectWeb//DTD JOnAS 2.4//EN";
    protected static final String JONAS_EJB_JAR_2_5_DTD = "jonas-ejb-jar_2_5.dtd";
    protected static final String JONAS_EJB_JAR_2_5_PUBLIC_ID = "-//ObjectWeb//DTD JOnAS 2.5//EN";
    protected static final String OLD_GENIC_CLASS_1 = "org.objectweb.jonas_ejb.tools.GenWholeIC";
    protected static final String OLD_GENIC_CLASS_2 = "org.objectweb.jonas_ejb.tools.GenIC";
    protected static final String RMI_ORB = "RMI";
    private String additionalargs;
    private String descriptorName;
    private String javac;
    private String javacopts;
    private String jonasDescriptorName;
    private File jonasroot;
    private String orb;
    private File outputdir;
    private String rmicopts;
    private boolean keepgenerated = false;
    private boolean nocompil = false;
    private boolean novalidation = false;
    private boolean secpropag = false;
    private boolean verbose = false;
    private boolean keepgeneric = false;
    private String suffix = ".jar";
    private boolean nogenic = false;

    public void setKeepgenerated(boolean z) {
        this.keepgenerated = z;
    }

    public void setAdditionalargs(String str) {
        this.additionalargs = str;
    }

    public void setNocompil(boolean z) {
        this.nocompil = z;
    }

    public void setNovalidation(boolean z) {
        this.novalidation = z;
    }

    public void setJavac(String str) {
        this.javac = str;
    }

    public void setJavacopts(String str) {
        this.javacopts = str;
    }

    public void setRmicopts(String str) {
        this.rmicopts = str;
    }

    public void setSecpropag(boolean z) {
        this.secpropag = z;
    }

    public void setVerbose(boolean z) {
        this.verbose = z;
    }

    public void setJonasroot(File file) {
        this.jonasroot = file;
    }

    public void setKeepgeneric(boolean z) {
        this.keepgeneric = z;
    }

    public void setJarsuffix(String str) {
        this.suffix = str;
    }

    public void setOrb(String str) {
        this.orb = str;
    }

    public void setNogenic(boolean z) {
        this.nogenic = z;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool, org.apache.tools.ant.taskdefs.optional.ejb.EJBDeploymentTool
    public void processDescriptor(String str, SAXParser sAXParser) {
        this.descriptorName = str;
        log("JOnAS Deployment Tool processing: " + this.descriptorName, 3);
        super.processDescriptor(this.descriptorName, sAXParser);
        if (this.outputdir != null) {
            log("Deleting temp output directory '" + this.outputdir + "'.", 3);
            deleteAllFiles(this.outputdir);
        }
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void writeJar(String str, File file, Hashtable<String, File> hashtable, String str2) throws BuildException {
        File vendorOutputJarFile = super.getVendorOutputJarFile(str);
        super.writeJar(str, vendorOutputJarFile, hashtable, str2);
        addGenICGeneratedFiles(vendorOutputJarFile, hashtable);
        super.writeJar(str, getVendorOutputJarFile(str), hashtable, str2);
        if (this.keepgeneric) {
            return;
        }
        log("Deleting generic JAR " + vendorOutputJarFile.toString(), 3);
        vendorOutputJarFile.delete();
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void addVendorFiles(Hashtable<String, File> hashtable, String str) {
        this.jonasDescriptorName = getJonasDescriptorName();
        File file = new File(getConfig().descriptorDir, this.jonasDescriptorName);
        if (file.exists()) {
            hashtable.put("META-INF/jonas-ejb-jar.xml", file);
        } else {
            log("Unable to locate the JOnAS deployment descriptor. It was expected to be in: " + file.getPath() + BranchConfig.LOCAL_REPOSITORY, 1);
        }
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected File getVendorOutputJarFile(String str) {
        return new File(getDestDir(), str + this.suffix);
    }

    private String getJonasDescriptorName() {
        String strSubstring;
        String strSubstring2;
        String str;
        int iLastIndexOf = this.descriptorName.lastIndexOf(File.separatorChar);
        boolean z = false;
        if (iLastIndexOf != -1) {
            int i = iLastIndexOf + 1;
            strSubstring2 = this.descriptorName.substring(0, i);
            strSubstring = this.descriptorName.substring(i);
        } else {
            strSubstring = this.descriptorName;
            strSubstring2 = "";
        }
        if (strSubstring.startsWith("ejb-jar.xml")) {
            return strSubstring2 + JONAS_DD;
        }
        int iIndexOf = this.descriptorName.indexOf(getConfig().baseNameTerminator, iLastIndexOf);
        if (iIndexOf < 0) {
            int iLastIndexOf2 = this.descriptorName.lastIndexOf(46) - 1;
            if (iLastIndexOf2 < 0) {
                iLastIndexOf2 = this.descriptorName.length() - 1;
            }
            iIndexOf = iLastIndexOf2;
            z = true;
        }
        int i2 = iIndexOf + 1;
        String strSubstring3 = this.descriptorName.substring(iLastIndexOf + 1, i2);
        String strSubstring4 = this.descriptorName.substring(i2);
        if (z) {
            str = strSubstring2 + "jonas-" + strSubstring3 + ".xml";
        } else {
            str = strSubstring2 + strSubstring3 + "jonas-" + strSubstring4;
        }
        log("Standard EJB descriptor name: " + this.descriptorName, 3);
        log("JOnAS-specific descriptor name: " + str, 3);
        return str;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0040  */
    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected String getJarBaseName(String str) {
        String jarBaseName;
        int iIndexOf;
        if (!getConfig().namingScheme.getValue().equals(EjbJar.NamingScheme.DESCRIPTOR) || str.contains(getConfig().baseNameTerminator)) {
            jarBaseName = null;
        } else {
            int iLastIndexOf = str.replace('\\', FastIgnoreRule.PATH_SEPARATOR).lastIndexOf(47);
            if (iLastIndexOf != -1) {
                iIndexOf = str.indexOf(".xml", iLastIndexOf);
            } else {
                iIndexOf = str.indexOf(".xml");
            }
            if (iIndexOf != -1) {
                jarBaseName = str.substring(0, iIndexOf);
            } else {
                jarBaseName = null;
            }
        }
        if (jarBaseName == null) {
            jarBaseName = super.getJarBaseName(str);
        }
        log("JAR base name: " + jarBaseName, 3);
        return jarBaseName;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void registerKnownDTDs(DescriptorHandler descriptorHandler) {
        descriptorHandler.registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN", this.jonasroot + File.separator + StringLookupFactory.KEY_XML + File.separator + EJB_JAR_1_1_DTD);
        descriptorHandler.registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 2.0//EN", this.jonasroot + File.separator + StringLookupFactory.KEY_XML + File.separator + EJB_JAR_2_0_DTD);
        descriptorHandler.registerDTD(JONAS_EJB_JAR_2_4_PUBLIC_ID, this.jonasroot + File.separator + StringLookupFactory.KEY_XML + File.separator + JONAS_EJB_JAR_2_4_DTD);
        descriptorHandler.registerDTD(JONAS_EJB_JAR_2_5_PUBLIC_ID, this.jonasroot + File.separator + StringLookupFactory.KEY_XML + File.separator + JONAS_EJB_JAR_2_5_DTD);
    }

    private void addGenICGeneratedFiles(File file, Hashtable<String, File> hashtable) {
        if (this.nogenic) {
            return;
        }
        Java java = new Java(getTask());
        java.setTaskName("genic");
        java.setFork(true);
        java.createJvmarg().setValue("-Dinstall.root=" + this.jonasroot);
        String str = this.jonasroot + File.separator + "config";
        File file2 = new File(str, "java.policy");
        if (file2.exists()) {
            java.createJvmarg().setValue("-Djava.security.policy=" + file2.toString());
        }
        try {
            this.outputdir = createTempDir();
            log("Using temporary output directory: " + this.outputdir, 3);
            java.createArg().setValue("-d");
            java.createArg().setFile(this.outputdir);
            Iterator<String> it = hashtable.keySet().iterator();
            while (it.hasNext()) {
                new File(this.outputdir + File.separator + it.next()).getParentFile().mkdirs();
            }
            log("Worked around a bug of GenIC 2.5.", 3);
            Path combinedClasspath = getCombinedClasspath();
            if (combinedClasspath == null) {
                combinedClasspath = new Path(getTask().getProject());
            }
            combinedClasspath.append(new Path(combinedClasspath.getProject(), str));
            combinedClasspath.append(new Path(combinedClasspath.getProject(), this.outputdir.toString()));
            if (this.orb != null) {
                combinedClasspath.append(new Path(combinedClasspath.getProject(), this.jonasroot + File.separator + Launcher.ANT_PRIVATELIB + File.separator + this.orb + "_jonas.jar"));
            }
            log("Using classpath: " + combinedClasspath.toString(), 3);
            java.setClasspath(combinedClasspath);
            String genicClassName = getGenicClassName(combinedClasspath);
            if (genicClassName == null) {
                log("Cannot find GenIC class in classpath.", 0);
                throw new BuildException("GenIC class not found, please check the classpath.");
            }
            log("Using '" + genicClassName + "' GenIC class.", 3);
            java.setClassname(genicClassName);
            if (this.keepgenerated) {
                java.createArg().setValue("-keepgenerated");
            }
            if (this.nocompil) {
                java.createArg().setValue("-nocompil");
            }
            if (this.novalidation) {
                java.createArg().setValue("-novalidation");
            }
            if (this.javac != null) {
                java.createArg().setValue("-javac");
                java.createArg().setLine(this.javac);
            }
            String str2 = this.javacopts;
            if (str2 != null && !str2.isEmpty()) {
                java.createArg().setValue("-javacopts");
                java.createArg().setLine(this.javacopts);
            }
            String str3 = this.rmicopts;
            if (str3 != null && !str3.isEmpty()) {
                java.createArg().setValue("-rmicopts");
                java.createArg().setLine(this.rmicopts);
            }
            if (this.secpropag) {
                java.createArg().setValue("-secpropag");
            }
            if (this.verbose) {
                java.createArg().setValue(SOSCmd.FLAG_VERBOSE);
            }
            if (this.additionalargs != null) {
                java.createArg().setValue(this.additionalargs);
            }
            java.createArg().setValue("-noaddinjar");
            java.createArg().setValue(file.getPath());
            log("Calling " + genicClassName + " for " + getConfig().descriptorDir + File.separator + this.descriptorName + BranchConfig.LOCAL_REPOSITORY, 3);
            if (java.executeJava() != 0) {
                log("Deleting temp output directory '" + this.outputdir + "'.", 3);
                deleteAllFiles(this.outputdir);
                if (!this.keepgeneric) {
                    log("Deleting generic JAR " + file.toString(), 3);
                    file.delete();
                }
                throw new BuildException("GenIC reported an error.");
            }
            addAllFiles(this.outputdir, "", hashtable);
        } catch (IOException e) {
            throw new BuildException("Cannot create temp dir: " + e.getMessage(), e);
        }
    }

    String getGenicClassName(Path path) {
        log("Looking for GenIC class in classpath: " + path.toString(), 3);
        AntClassLoader antClassLoaderCreateClassLoader = path.getProject().createClassLoader(path);
        try {
            try {
                antClassLoaderCreateClassLoader.loadClass(GENIC_CLASS);
                log("Found GenIC class 'org.objectweb.jonas_ejb.genic.GenIC' in classpath.", 3);
                if (antClassLoaderCreateClassLoader != null) {
                    antClassLoaderCreateClassLoader.close();
                }
                return GENIC_CLASS;
            } catch (ClassNotFoundException unused) {
                log("GenIC class 'org.objectweb.jonas_ejb.genic.GenIC' not found in classpath.", 3);
                try {
                    antClassLoaderCreateClassLoader.loadClass(OLD_GENIC_CLASS_1);
                    log("Found GenIC class 'org.objectweb.jonas_ejb.tools.GenWholeIC' in classpath.", 3);
                    if (antClassLoaderCreateClassLoader != null) {
                        antClassLoaderCreateClassLoader.close();
                    }
                    return OLD_GENIC_CLASS_1;
                } catch (ClassNotFoundException unused2) {
                    log("GenIC class 'org.objectweb.jonas_ejb.tools.GenWholeIC' not found in classpath.", 3);
                    try {
                        antClassLoaderCreateClassLoader.loadClass(OLD_GENIC_CLASS_2);
                        log("Found GenIC class 'org.objectweb.jonas_ejb.tools.GenIC' in classpath.", 3);
                        if (antClassLoaderCreateClassLoader != null) {
                            antClassLoaderCreateClassLoader.close();
                        }
                        return OLD_GENIC_CLASS_2;
                    } catch (ClassNotFoundException unused3) {
                        log("GenIC class 'org.objectweb.jonas_ejb.tools.GenIC' not found in classpath.", 3);
                        if (antClassLoaderCreateClassLoader == null) {
                            return null;
                        }
                        antClassLoaderCreateClassLoader.close();
                        return null;
                    }
                }
            }
        } catch (Throwable th) {
            if (antClassLoaderCreateClassLoader != null) {
                try {
                    antClassLoaderCreateClassLoader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    @Override // org.apache.tools.ant.taskdefs.optional.ejb.GenericDeploymentTool
    protected void checkConfiguration(String str, SAXParser sAXParser) throws BuildException {
        File file = this.jonasroot;
        if (file == null) {
            throw new BuildException("The jonasroot attribute is not set.");
        }
        if (!file.isDirectory()) {
            throw new BuildException("The jonasroot attribute '%s' is not a valid directory.", this.jonasroot);
        }
        List listAsList = Arrays.asList(RMI_ORB, JEREMIE_ORB, DAVID_ORB);
        String str2 = this.orb;
        if (str2 != null && !listAsList.contains(str2)) {
            throw new BuildException("The orb attribute '%s' is not valid (must be one of %s.", this.orb, listAsList);
        }
        String str3 = this.additionalargs;
        if (str3 != null && str3.isEmpty()) {
            throw new BuildException("Empty additionalargs attribute.");
        }
        String str4 = this.javac;
        if (str4 != null && str4.isEmpty()) {
            throw new BuildException("Empty javac attribute.");
        }
    }

    private File createTempDir() throws IOException {
        return Files.createTempDirectory("genic", new FileAttribute[0]).toFile();
    }

    private void deleteAllFiles(File file) {
        if (file.isDirectory()) {
            for (File file2 : file.listFiles()) {
                deleteAllFiles(file2);
            }
        }
        file.delete();
    }

    private void addAllFiles(File file, String str, Hashtable<String, File> hashtable) {
        String name;
        if (!file.exists()) {
            throw new IllegalArgumentException();
        }
        if (file.isDirectory()) {
            for (File file2 : file.listFiles()) {
                if (str.isEmpty()) {
                    name = file2.getName();
                } else {
                    name = str + File.separator + file2.getName();
                }
                addAllFiles(file2, name, hashtable);
            }
            return;
        }
        hashtable.put(str, file);
    }
}
