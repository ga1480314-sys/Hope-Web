package org.apache.tools.ant.taskdefs.optional.ejb;

import com.umeng.analytics.pro.d;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Paths;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.StringTokenizer;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.stream.Stream;
import javax.xml.parsers.SAXParser;
import javax.xml.parsers.SAXParserFactory;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.commons.lang3.ClassUtils;
import org.apache.commons.lang3.StringUtils;
import org.apache.commons.lang3.SystemProperties;
import org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter;
import org.eclipse.jgit.lib.BranchConfig;
import org.xml.sax.AttributeList;
import org.xml.sax.HandlerBase;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes2.dex */
public class IPlanetEjbc {
    private static final String ENTITY_BEAN = "entity";
    private static final int MAX_NUM_ARGS = 8;
    private static final int MIN_NUM_ARGS = 2;
    private static final int NUM_CLASSES_WITHOUT_IIOP = 9;
    private static final int NUM_CLASSES_WITH_IIOP = 15;
    private static final String STATEFUL_SESSION = "stateful";
    private static final String STATELESS_SESSION = "stateless";
    private String classpath;
    private String[] classpathElements;
    private File destDirectory;
    private String displayName;
    private File iasDescriptor;
    private File iasHomeDir;
    private SAXParser parser;
    private File stdDescriptor;
    private boolean retainSource = false;
    private boolean debugOutput = false;
    private EjbcHandler handler = new EjbcHandler();
    private Hashtable<String, File> ejbFiles = new Hashtable<>();

    public IPlanetEjbc(File file, File file2, File file3, String str, SAXParser sAXParser) {
        this.stdDescriptor = file;
        this.iasDescriptor = file2;
        this.destDirectory = file3;
        this.classpath = str;
        this.parser = sAXParser;
        if (str != null) {
            StringTokenizer stringTokenizer = new StringTokenizer(str, File.pathSeparator);
            this.classpathElements = (String[]) Collections.list(stringTokenizer).toArray(new String[stringTokenizer.countTokens()]);
        }
    }

    public void setRetainSource(boolean z) {
        this.retainSource = z;
    }

    public void setDebugOutput(boolean z) {
        this.debugOutput = z;
    }

    public void registerDTD(String str, String str2) {
        this.handler.registerDTD(str, str2);
    }

    public void setIasHomeDir(File file) {
        this.iasHomeDir = file;
    }

    public Hashtable<String, File> getEjbFiles() {
        return this.ejbFiles;
    }

    public String getDisplayName() {
        return this.displayName;
    }

    public String[] getCmpDescriptors() {
        return (String[]) Stream.of((Object[]) this.handler.getEjbs()).map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.IPlanetEjbc$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((IPlanetEjbc.EjbInfo) obj).getCmpDescriptors();
            }
        }).flatMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.IPlanetEjbc$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((List) obj).stream();
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.IPlanetEjbc$$ExternalSyntheticLambda2
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return IPlanetEjbc.lambda$getCmpDescriptors$0(i);
            }
        });
    }

    static /* synthetic */ String[] lambda$getCmpDescriptors$0(int i) {
        return new String[i];
    }

    public static void main(String[] strArr) {
        if (strArr.length < 2 || strArr.length > 8) {
            usage();
            return;
        }
        File file = new File(strArr[strArr.length - 2]);
        File file2 = new File(strArr[strArr.length - 1]);
        String str = null;
        int i = 0;
        boolean z = false;
        boolean z2 = false;
        File file3 = null;
        while (i < strArr.length - 2) {
            if ("-classpath".equals(strArr[i])) {
                i++;
                str = strArr[i];
            } else if ("-d".equals(strArr[i])) {
                i++;
                file3 = new File(strArr[i]);
            } else if ("-debug".equals(strArr[i])) {
                z = true;
            } else {
                if (!"-keepsource".equals(strArr[i])) {
                    usage();
                    return;
                }
                z2 = true;
            }
            i++;
        }
        String property = str == null ? System.getProperties().getProperty(SystemProperties.JAVA_CLASS_PATH) : str;
        File file4 = file3 == null ? new File(System.getProperties().getProperty("user.dir")) : file3;
        SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
        sAXParserFactoryNewInstance.setValidating(true);
        try {
            IPlanetEjbc iPlanetEjbc = new IPlanetEjbc(file, file2, file4, property, sAXParserFactoryNewInstance.newSAXParser());
            iPlanetEjbc.setDebugOutput(z);
            iPlanetEjbc.setRetainSource(z2);
            try {
                iPlanetEjbc.execute();
            } catch (IOException e) {
                System.out.println("An IOException has occurred while reading the XML descriptors (" + e.getMessage() + ").");
            } catch (EjbcException e2) {
                System.out.println("An error has occurred while executing the ejbc utility (" + e2.getMessage() + ").");
            } catch (SAXException e3) {
                System.out.println("A SAXException has occurred while reading the XML descriptors (" + e3.getMessage() + ").");
            }
        } catch (Exception e4) {
            System.out.println("An exception was generated while trying to ");
            System.out.println("create a new SAXParser.");
            e4.printStackTrace();
        }
    }

    private static void usage() {
        System.out.println("java org.apache.tools.ant.taskdefs.optional.ejb.IPlanetEjbc \\");
        System.out.println("  [OPTIONS] [EJB 1.1 descriptor] [iAS EJB descriptor]");
        System.out.println();
        System.out.println("Where OPTIONS are:");
        System.out.println("  -debug -- for additional debugging output");
        System.out.println("  -keepsource -- to retain Java source files generated");
        System.out.println("  -classpath [classpath] -- classpath used for compilation");
        System.out.println("  -d [destination directory] -- directory for compiled classes");
        System.out.println();
        System.out.println("If a classpath is not specified, the system classpath");
        System.out.println("will be used.  If a destination directory is not specified,");
        System.out.println("the current working directory will be used (classes will");
        System.out.println("still be placed in subfolders which correspond to their");
        System.out.println("package name).");
        System.out.println();
        System.out.println("The EJB home interface, remote interface, and implementation");
        System.out.println("class must be found in the destination directory.  In");
        System.out.println("addition, the destination will look for the stubs and skeletons");
        System.out.println("in the destination directory to ensure they are up to date.");
    }

    public void execute() throws EjbcException, SAXException, IOException {
        checkConfiguration();
        EjbInfo[] ejbs = getEjbs();
        for (EjbInfo ejbInfo : ejbs) {
            log("EJBInfo...");
            log(ejbInfo.toString());
        }
        for (EjbInfo ejbInfo2 : ejbs) {
            ejbInfo2.checkConfiguration(this.destDirectory);
            if (ejbInfo2.mustBeRecompiled(this.destDirectory)) {
                log(ejbInfo2.getName() + " must be recompiled using ejbc.");
                callEjbc(buildArgumentList(ejbInfo2));
            } else {
                log(ejbInfo2.getName() + " is up to date.");
            }
        }
    }

    private void callEjbc(String[] strArr) {
        String str = (this.iasHomeDir == null ? "" : this.iasHomeDir.toString() + File.separator + "bin" + File.separator) + "ejbc ";
        String strM = UByte$$ExternalSyntheticBackport0.m(StringUtils.SPACE, strArr);
        log(str + strM);
        try {
            Process processExec = Runtime.getRuntime().exec(str + strM);
            RedirectOutput redirectOutput = new RedirectOutput(processExec.getInputStream());
            RedirectOutput redirectOutput2 = new RedirectOutput(processExec.getErrorStream());
            redirectOutput.start();
            redirectOutput2.start();
            processExec.waitFor();
            processExec.destroy();
        } catch (IOException e) {
            log("An IOException has occurred while trying to execute ejbc.");
            log(org.apache.tools.ant.util.StringUtils.getStackTrace(e));
        } catch (InterruptedException unused) {
        }
    }

    protected void checkConfiguration() throws EjbcException {
        StringBuilder sb = new StringBuilder();
        if (this.stdDescriptor == null) {
            sb.append("A standard XML descriptor file must be specified.  ");
        }
        if (this.iasDescriptor == null) {
            sb.append("An iAS-specific XML descriptor file must be specified.  ");
        }
        if (this.classpath == null) {
            sb.append("A classpath must be specified.    ");
        }
        if (this.parser == null) {
            sb.append("An XML parser must be specified.    ");
        }
        File file = this.destDirectory;
        if (file == null) {
            sb.append("A destination directory must be specified.  ");
        } else if (!file.exists()) {
            sb.append("The destination directory specified does not exist.  ");
        } else if (!this.destDirectory.isDirectory()) {
            sb.append("The destination specified is not a directory.  ");
        }
        if (sb.length() > 0) {
            throw new EjbcException(sb.toString());
        }
    }

    private EjbInfo[] getEjbs() throws SAXException, IOException {
        this.parser.parse(this.stdDescriptor, this.handler);
        this.parser.parse(this.iasDescriptor, this.handler);
        return this.handler.getEjbs();
    }

    private String[] buildArgumentList(EjbInfo ejbInfo) {
        ArrayList arrayList = new ArrayList();
        if (this.debugOutput) {
            arrayList.add("-debug");
        }
        if (ejbInfo.getBeantype().equals(STATELESS_SESSION)) {
            arrayList.add("-sl");
        } else if (ejbInfo.getBeantype().equals(STATEFUL_SESSION)) {
            arrayList.add("-sf");
        }
        if (ejbInfo.getIiop()) {
            arrayList.add("-iiop");
        }
        if (ejbInfo.getCmp()) {
            arrayList.add("-cmp");
        }
        if (this.retainSource) {
            arrayList.add("-gs");
        }
        if (ejbInfo.getHasession()) {
            arrayList.add("-fo");
        }
        arrayList.add("-classpath");
        arrayList.add(this.classpath);
        arrayList.add("-d");
        arrayList.add(this.destDirectory.toString());
        arrayList.add(ejbInfo.getHome().getQualifiedClassName());
        arrayList.add(ejbInfo.getRemote().getQualifiedClassName());
        arrayList.add(ejbInfo.getImplementation().getQualifiedClassName());
        return (String[]) arrayList.toArray(new String[0]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void log(String str) {
        if (this.debugOutput) {
            System.out.println(str);
        }
    }

    public class EjbcException extends Exception {
        private static final long serialVersionUID = 1;

        public EjbcException(String str) {
            super(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class EjbcHandler extends HandlerBase {
        private static final String DEFAULT_IAS60_DTD_LOCATION = "IASEjb_jar_1_0.dtd";
        private static final String DEFAULT_IAS60_EJB11_DTD_LOCATION = "ejb-jar_1_1.dtd";
        private static final String PUBLICID_EJB11 = "-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN";
        private static final String PUBLICID_IPLANET_EJB_60 = "-//Sun Microsystems, Inc.//DTD iAS Enterprise JavaBeans 1.0//EN";
        private EjbInfo currentEjb;
        private String currentText;
        private String ejbType;
        private Map<String, String> resourceDtds = new HashMap();
        private Map<String, String> fileDtds = new HashMap();
        private Map<String, EjbInfo> ejbs = new HashMap();
        private boolean iasDescriptor = false;
        private String currentLoc = "";

        public EjbcHandler() {
            registerDTD("-//Sun Microsystems, Inc.//DTD Enterprise JavaBeans 1.1//EN", DEFAULT_IAS60_EJB11_DTD_LOCATION);
            registerDTD(PUBLICID_IPLANET_EJB_60, DEFAULT_IAS60_DTD_LOCATION);
        }

        public EjbInfo[] getEjbs() {
            return (EjbInfo[]) this.ejbs.values().toArray(new EjbInfo[0]);
        }

        public String getDisplayName() {
            return IPlanetEjbc.this.displayName;
        }

        public void registerDTD(String str, String str2) {
            IPlanetEjbc.this.log("Registering: " + str2);
            if (str == null || str2 == null) {
                return;
            }
            if (ClassLoader.getSystemResource(str2) != null) {
                IPlanetEjbc.this.log("Found resource: " + str2);
                this.resourceDtds.put(str, str2);
                return;
            }
            File file = new File(str2);
            if (file.exists() && file.isFile()) {
                IPlanetEjbc.this.log("Found file: " + str2);
                this.fileDtds.put(str, str2);
            }
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.EntityResolver
        public InputSource resolveEntity(String str, String str2) throws SAXException {
            InputStream inputStreamNewInputStream = null;
            try {
                String str3 = this.resourceDtds.get(str);
                if (str3 != null) {
                    inputStreamNewInputStream = ClassLoader.getSystemResource(str3).openStream();
                } else {
                    String str4 = this.fileDtds.get(str);
                    if (str4 != null) {
                        inputStreamNewInputStream = Files.newInputStream(Paths.get(str4, new String[0]), new OpenOption[0]);
                    }
                }
            } catch (IOException unused) {
            }
            if (inputStreamNewInputStream == null) {
                return super.resolveEntity(str, str2);
            }
            return new InputSource(inputStreamNewInputStream);
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void startElement(String str, AttributeList attributeList) throws SAXException {
            String str2 = this.currentLoc + "\\" + str;
            this.currentLoc = str2;
            this.currentText = "";
            if ("\\ejb-jar".equals(str2)) {
                this.iasDescriptor = false;
            } else if ("\\ias-ejb-jar".equals(this.currentLoc)) {
                this.iasDescriptor = true;
            }
            if (d.aw.equals(str) || IPlanetEjbc.ENTITY_BEAN.equals(str)) {
                this.ejbType = str;
            }
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void characters(char[] cArr, int i, int i2) throws SAXException {
            this.currentText += new String(cArr).substring(i, i2 + i);
        }

        @Override // org.xml.sax.HandlerBase, org.xml.sax.DocumentHandler
        public void endElement(String str) throws SAXException {
            if (this.iasDescriptor) {
                iasCharacters(this.currentText);
            } else {
                stdCharacters(this.currentText);
            }
            int length = str.length() + 1;
            this.currentLoc = this.currentLoc.substring(0, this.currentLoc.length() - length);
        }

        private void stdCharacters(String str) {
            if ("\\ejb-jar\\display-name".equals(this.currentLoc)) {
                IPlanetEjbc.this.displayName = str;
                return;
            }
            String str2 = "\\ejb-jar\\enterprise-beans\\" + this.ejbType;
            if ((str2 + "\\ejb-name").equals(this.currentLoc)) {
                this.currentEjb = this.ejbs.computeIfAbsent(str, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.IPlanetEjbc$EjbcHandler$$ExternalSyntheticLambda1
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return this.f$0.m2115lambda$stdCharacters$0$orgapachetoolsanttaskdefsoptionalejbIPlanetEjbc$EjbcHandler((String) obj);
                    }
                });
                return;
            }
            if ((str2 + "\\home").equals(this.currentLoc)) {
                this.currentEjb.setHome(str);
                return;
            }
            if ((str2 + "\\remote").equals(this.currentLoc)) {
                this.currentEjb.setRemote(str);
                return;
            }
            if ((str2 + "\\ejb-class").equals(this.currentLoc)) {
                this.currentEjb.setImplementation(str);
                return;
            }
            if ((str2 + "\\prim-key-class").equals(this.currentLoc)) {
                this.currentEjb.setPrimaryKey(str);
            } else if ((str2 + "\\session-type").equals(this.currentLoc)) {
                this.currentEjb.setBeantype(str);
            } else if ((str2 + "\\persistence-type").equals(this.currentLoc)) {
                this.currentEjb.setCmp(str);
            }
        }

        /* JADX INFO: renamed from: lambda$stdCharacters$0$org-apache-tools-ant-taskdefs-optional-ejb-IPlanetEjbc$EjbcHandler, reason: not valid java name */
        /* synthetic */ EjbInfo m2115lambda$stdCharacters$0$orgapachetoolsanttaskdefsoptionalejbIPlanetEjbc$EjbcHandler(String str) {
            return IPlanetEjbc.this.new EjbInfo(str);
        }

        private void iasCharacters(String str) {
            String str2 = "\\ias-ejb-jar\\enterprise-beans\\" + this.ejbType;
            if ((str2 + "\\ejb-name").equals(this.currentLoc)) {
                this.currentEjb = this.ejbs.computeIfAbsent(str, new Function() { // from class: org.apache.tools.ant.taskdefs.optional.ejb.IPlanetEjbc$EjbcHandler$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return this.f$0.m2114lambda$iasCharacters$1$orgapachetoolsanttaskdefsoptionalejbIPlanetEjbc$EjbcHandler((String) obj);
                    }
                });
                return;
            }
            if ((str2 + "\\iiop").equals(this.currentLoc)) {
                this.currentEjb.setIiop(str);
            } else if ((str2 + "\\failover-required").equals(this.currentLoc)) {
                this.currentEjb.setHasession(str);
            } else if ((str2 + "\\persistence-manager\\properties-file-location").equals(this.currentLoc)) {
                this.currentEjb.addCmpDescriptor(str);
            }
        }

        /* JADX INFO: renamed from: lambda$iasCharacters$1$org-apache-tools-ant-taskdefs-optional-ejb-IPlanetEjbc$EjbcHandler, reason: not valid java name */
        /* synthetic */ EjbInfo m2114lambda$iasCharacters$1$orgapachetoolsanttaskdefsoptionalejbIPlanetEjbc$EjbcHandler(String str) {
            return IPlanetEjbc.this.new EjbInfo(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class EjbInfo {
        private Classname home;
        private Classname implementation;
        private String name;
        private Classname primaryKey;
        private Classname remote;
        private String beantype = IPlanetEjbc.ENTITY_BEAN;
        private boolean cmp = false;
        private boolean iiop = false;
        private boolean hasession = false;
        private List<String> cmpDescriptors = new ArrayList();

        public EjbInfo(String str) {
            this.name = str;
        }

        public String getName() {
            String str = this.name;
            if (str != null) {
                return str;
            }
            Classname classname = this.implementation;
            return classname == null ? "[unnamed]" : classname.getClassName();
        }

        public void setHome(String str) {
            setHome(new Classname(str));
        }

        public void setHome(Classname classname) {
            this.home = classname;
        }

        public Classname getHome() {
            return this.home;
        }

        public void setRemote(String str) {
            setRemote(new Classname(str));
        }

        public void setRemote(Classname classname) {
            this.remote = classname;
        }

        public Classname getRemote() {
            return this.remote;
        }

        public void setImplementation(String str) {
            setImplementation(new Classname(str));
        }

        public void setImplementation(Classname classname) {
            this.implementation = classname;
        }

        public Classname getImplementation() {
            return this.implementation;
        }

        public void setPrimaryKey(String str) {
            setPrimaryKey(new Classname(str));
        }

        public void setPrimaryKey(Classname classname) {
            this.primaryKey = classname;
        }

        public Classname getPrimaryKey() {
            return this.primaryKey;
        }

        public void setBeantype(String str) {
            this.beantype = str.toLowerCase();
        }

        public String getBeantype() {
            return this.beantype;
        }

        public void setCmp(boolean z) {
            this.cmp = z;
        }

        public void setCmp(String str) {
            setCmp("Container".equals(str));
        }

        public boolean getCmp() {
            return this.cmp;
        }

        public void setIiop(boolean z) {
            this.iiop = z;
        }

        public void setIiop(String str) {
            setIiop(Boolean.parseBoolean(str));
        }

        public boolean getIiop() {
            return this.iiop;
        }

        public void setHasession(boolean z) {
            this.hasession = z;
        }

        public void setHasession(String str) {
            setHasession(Boolean.parseBoolean(str));
        }

        public boolean getHasession() {
            return this.hasession;
        }

        public void addCmpDescriptor(String str) {
            this.cmpDescriptors.add(str);
        }

        public List<String> getCmpDescriptors() {
            return this.cmpDescriptors;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void checkConfiguration(File file) throws EjbcException {
            if (this.home == null) {
                throw IPlanetEjbc.this.new EjbcException("A home interface was not found for the " + this.name + " EJB.");
            }
            if (this.remote == null) {
                throw IPlanetEjbc.this.new EjbcException("A remote interface was not found for the " + this.name + " EJB.");
            }
            if (this.implementation == null) {
                throw IPlanetEjbc.this.new EjbcException("An EJB implementation class was not found for the " + this.name + " EJB.");
            }
            if (!this.beantype.equals(IPlanetEjbc.ENTITY_BEAN) && !this.beantype.equals(IPlanetEjbc.STATELESS_SESSION) && !this.beantype.equals(IPlanetEjbc.STATEFUL_SESSION)) {
                throw IPlanetEjbc.this.new EjbcException("The beantype found (" + this.beantype + ") isn't valid in the " + this.name + " EJB.");
            }
            if (this.cmp && !this.beantype.equals(IPlanetEjbc.ENTITY_BEAN)) {
                System.out.println("CMP stubs and skeletons may not be generated for a Session Bean -- the \"cmp\" attribute will be ignoredfor the " + this.name + " EJB.");
            }
            if (this.hasession && !this.beantype.equals(IPlanetEjbc.STATEFUL_SESSION)) {
                System.out.println("Highly available stubs and skeletons may only be generated for a Stateful Session Bean-- the \"hasession\" attribute will be ignored for the " + this.name + " EJB.");
            }
            if (!this.remote.getClassFile(file).exists()) {
                throw IPlanetEjbc.this.new EjbcException("The remote interface " + this.remote.getQualifiedClassName() + " could not be found.");
            }
            if (!this.home.getClassFile(file).exists()) {
                throw IPlanetEjbc.this.new EjbcException("The home interface " + this.home.getQualifiedClassName() + " could not be found.");
            }
            if (!this.implementation.getClassFile(file).exists()) {
                throw IPlanetEjbc.this.new EjbcException("The EJB implementation class " + this.implementation.getQualifiedClassName() + " could not be found.");
            }
        }

        public boolean mustBeRecompiled(File file) {
            return destClassesModified(file) < sourceClassesModified(file);
        }

        private long sourceClassesModified(File file) {
            File classFile;
            File classFile2 = this.remote.getClassFile(file);
            long jLastModified = classFile2.lastModified();
            if (jLastModified == -1) {
                System.out.println("The class " + this.remote.getQualifiedClassName() + " couldn't be found on the classpath");
                return -1L;
            }
            File classFile3 = this.home.getClassFile(file);
            long jLastModified2 = classFile3.lastModified();
            if (jLastModified2 == -1) {
                System.out.println("The class " + this.home.getQualifiedClassName() + " couldn't be found on the classpath");
                return -1L;
            }
            long jMax = Math.max(jLastModified, jLastModified2);
            Classname classname = this.primaryKey;
            if (classname != null) {
                classFile = classname.getClassFile(file);
                long jLastModified3 = classFile.lastModified();
                if (jLastModified3 == -1) {
                    System.out.println("The class " + this.primaryKey.getQualifiedClassName() + "couldn't be found on the classpath");
                    return -1L;
                }
                jMax = Math.max(jMax, jLastModified3);
            } else {
                classFile = null;
            }
            File classFile4 = this.implementation.getClassFile(file);
            if (classFile4.lastModified() == -1) {
                System.out.println("The class " + this.implementation.getQualifiedClassName() + " couldn't be found on the classpath");
                return -1L;
            }
            IPlanetEjbc.this.ejbFiles.put(this.remote.getQualifiedClassName().replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class", classFile2);
            IPlanetEjbc.this.ejbFiles.put(this.home.getQualifiedClassName().replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class", classFile3);
            IPlanetEjbc.this.ejbFiles.put(this.implementation.getQualifiedClassName().replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class", classFile4);
            if (classFile != null) {
                IPlanetEjbc.this.ejbFiles.put(this.primaryKey.getQualifiedClassName().replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class", classFile);
            }
            return jMax;
        }

        private long destClassesModified(File file) {
            String[] strArrClassesToGenerate = classesToGenerate();
            long epochMilli = Instant.now().toEpochMilli();
            boolean z = true;
            for (String str : strArrClassesToGenerate) {
                String str2 = str.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class";
                File file2 = new File(file, str2);
                IPlanetEjbc.this.ejbFiles.put(str2, file2);
                z = z && file2.exists();
                if (z) {
                    epochMilli = Math.min(epochMilli, file2.lastModified());
                }
            }
            if (z) {
                return epochMilli;
            }
            return -1L;
        }

        private String[] classesToGenerate() {
            String[] strArr = this.iiop ? new String[15] : new String[9];
            String str = this.remote.getPackageName() + BranchConfig.LOCAL_REPOSITORY;
            String className = this.remote.getClassName();
            String str2 = this.home.getPackageName() + BranchConfig.LOCAL_REPOSITORY;
            String className2 = this.home.getClassName();
            String str3 = this.implementation.getPackageName() + BranchConfig.LOCAL_REPOSITORY;
            String qualifiedWithUnderscores = this.implementation.getQualifiedWithUnderscores();
            strArr[0] = str3 + "ejb_fac_" + qualifiedWithUnderscores;
            strArr[1] = str3 + "ejb_home_" + qualifiedWithUnderscores;
            strArr[2] = str3 + "ejb_skel_" + qualifiedWithUnderscores;
            strArr[3] = str + "ejb_kcp_skel_" + className;
            strArr[4] = str2 + "ejb_kcp_skel_" + className2;
            strArr[5] = str + "ejb_kcp_stub_" + className;
            strArr[6] = str2 + "ejb_kcp_stub_" + className2;
            strArr[7] = str + "ejb_stub_" + className;
            strArr[8] = str2 + "ejb_stub_" + className2;
            if (!this.iiop) {
                return strArr;
            }
            strArr[9] = "org.omg.stub." + str + "_" + className + DefaultRmicAdapter.RMI_STUB_SUFFIX;
            strArr[10] = "org.omg.stub." + str2 + "_" + className2 + DefaultRmicAdapter.RMI_STUB_SUFFIX;
            strArr[11] = "org.omg.stub." + str + "_ejb_RmiCorbaBridge_" + className + DefaultRmicAdapter.RMI_TIE_SUFFIX;
            strArr[12] = "org.omg.stub." + str2 + "_ejb_RmiCorbaBridge_" + className2 + DefaultRmicAdapter.RMI_TIE_SUFFIX;
            strArr[13] = str + "ejb_RmiCorbaBridge_" + className;
            strArr[14] = str2 + "ejb_RmiCorbaBridge_" + className2;
            return strArr;
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("EJB name: " + this.name + "\n\r              home:      " + this.home + "\n\r              remote:    " + this.remote + "\n\r              impl:      " + this.implementation + "\n\r              primaryKey: " + this.primaryKey + "\n\r              beantype:  " + this.beantype + "\n\r              cmp:       " + this.cmp + "\n\r              iiop:      " + this.iiop + "\n\r              hasession: " + this.hasession);
            Iterator<String> it = this.cmpDescriptors.iterator();
            while (it.hasNext()) {
                sb.append("\n\r              CMP Descriptor: ").append(it.next());
            }
            return sb.toString();
        }
    }

    private static class Classname {
        private String className;
        private String packageName;
        private String qualifiedName;

        public Classname(String str) {
            if (str == null) {
                return;
            }
            this.qualifiedName = str;
            int iLastIndexOf = str.lastIndexOf(46);
            if (iLastIndexOf == -1) {
                this.className = str;
                this.packageName = "";
            } else {
                this.packageName = str.substring(0, iLastIndexOf);
                this.className = str.substring(iLastIndexOf + 1);
            }
        }

        public String getQualifiedClassName() {
            return this.qualifiedName;
        }

        public String getPackageName() {
            return this.packageName;
        }

        public String getClassName() {
            return this.className;
        }

        public String getQualifiedWithUnderscores() {
            return this.qualifiedName.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, '_');
        }

        public File getClassFile(File file) {
            return new File(file, this.qualifiedName.replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, File.separatorChar) + ".class");
        }

        public String toString() {
            return getQualifiedClassName();
        }
    }

    private static class RedirectOutput extends Thread {
        private InputStream stream;

        public RedirectOutput(InputStream inputStream) {
            this.stream = inputStream;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            try {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(this.stream));
                while (true) {
                    try {
                        String line = bufferedReader.readLine();
                        if (line != null) {
                            System.out.println(line);
                        } else {
                            bufferedReader.close();
                            return;
                        }
                    } catch (Throwable th) {
                        try {
                            bufferedReader.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                    e.printStackTrace();
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
}
