package org.apache.tools.ant.types;

import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.Locale;
import java.util.Stack;
import org.apache.commons.lang3.SystemProperties;
import org.apache.commons.text.lookup.StringLookupFactory;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.PathTokenizer;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.launch.Launcher;
import org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory;
import org.apache.tools.ant.taskdefs.optional.j2ee.HotDeploymentTool;
import org.apache.tools.ant.types.resources.FileResourceIterator;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.eclipse.jgit.lib.ConfigConstants;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
public class Path extends DataType implements Cloneable, ResourceCollection {
    private boolean cache;
    private Boolean preserveBC;
    private Union union;
    public static Path systemClasspath = new Path(null, System.getProperty(SystemProperties.JAVA_CLASS_PATH));
    public static final Path systemBootClasspath = new Path(null, System.getProperty("sun.boot.class.path"));

    public class PathElement implements ResourceCollection {
        private String[] parts;

        @Override // org.apache.tools.ant.types.ResourceCollection
        public boolean isFilesystemOnly() {
            return true;
        }

        public PathElement() {
        }

        public void setLocation(File file) {
            this.parts = new String[]{Path.translateFile(file.getAbsolutePath())};
        }

        public void setPath(String str) {
            this.parts = Path.translatePath(Path.this.getProject(), str);
        }

        public String[] getParts() {
            return this.parts;
        }

        @Override // java.lang.Iterable
        public Iterator<Resource> iterator() {
            return new FileResourceIterator(Path.this.getProject(), null, this.parts);
        }

        @Override // org.apache.tools.ant.types.ResourceCollection
        public int size() {
            String[] strArr = this.parts;
            if (strArr == null) {
                return 0;
            }
            return strArr.length;
        }
    }

    public Path(Project project, String str) {
        this(project);
        createPathElement().setPath(str);
    }

    public Path(Project project) {
        this.union = null;
        this.cache = false;
        setProject(project);
    }

    public void setLocation(File file) throws BuildException {
        checkAttributesAllowed();
        createPathElement().setLocation(file);
    }

    public void setPath(String str) throws BuildException {
        checkAttributesAllowed();
        createPathElement().setPath(str);
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) throws BuildException {
        if (this.union != null) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    public PathElement createPathElement() throws BuildException {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        PathElement pathElement = new PathElement();
        add(pathElement);
        return pathElement;
    }

    public void addFileset(FileSet fileSet) throws BuildException {
        if (fileSet.getProject() == null) {
            fileSet.setProject(getProject());
        }
        add(fileSet);
    }

    public void addFilelist(FileList fileList) throws BuildException {
        if (fileList.getProject() == null) {
            fileList.setProject(getProject());
        }
        add(fileList);
    }

    public void addDirset(DirSet dirSet) throws BuildException {
        if (dirSet.getProject() == null) {
            dirSet.setProject(getProject());
        }
        add(dirSet);
    }

    public void add(Path path) throws BuildException {
        if (path == this) {
            throw circularReference();
        }
        if (path.getProject() == null) {
            path.setProject(getProject());
        }
        add((ResourceCollection) path);
    }

    public void add(ResourceCollection resourceCollection) {
        checkChildrenAllowed();
        if (resourceCollection == null) {
            return;
        }
        if (this.union == null) {
            Union union = new Union();
            this.union = union;
            union.setProject(getProject());
            this.union.setCache(this.cache);
        }
        this.union.add(resourceCollection);
        setChecked(false);
    }

    public Path createPath() throws BuildException {
        Path path = new Path(getProject());
        add(path);
        return path;
    }

    public void append(Path path) {
        if (path == null) {
            return;
        }
        add(path);
    }

    public void addExisting(Path path) {
        addExisting(path, false);
    }

    public void addExisting(Path path, boolean z) {
        File file = z ? new File(System.getProperty("user.dir")) : null;
        for (String str : path.list()) {
            File fileResolveFile = resolveFile(getProject(), str);
            if (z && !fileResolveFile.exists()) {
                fileResolveFile = new File(file, str);
            }
            if (fileResolveFile.exists()) {
                setLocation(fileResolveFile);
            } else if (fileResolveFile.getParentFile() != null && fileResolveFile.getParentFile().exists() && containsWildcards(fileResolveFile.getName())) {
                setLocation(fileResolveFile);
                log("adding " + fileResolveFile + " which contains wildcards and may not do what you intend it to do depending on your OS or version of Java", 3);
            } else {
                log("dropping " + fileResolveFile + " from path as it doesn't exist", 3);
            }
        }
    }

    public void setCache(boolean z) {
        checkAttributesAllowed();
        this.cache = z;
        Union union = this.union;
        if (union != null) {
            union.setCache(z);
        }
    }

    public String[] list() {
        if (isReference()) {
            return getRef().list();
        }
        return assertFilesystemOnly(this.union) == null ? new String[0] : this.union.list();
    }

    @Override // org.apache.tools.ant.types.DataType
    public String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        Union union = this.union;
        return union == null ? "" : union.toString();
    }

    public static String[] translatePath(Project project, String str) {
        if (str == null) {
            return new String[0];
        }
        ArrayList arrayList = new ArrayList();
        PathTokenizer pathTokenizer = new PathTokenizer(str);
        while (pathTokenizer.hasMoreTokens()) {
            StringBuffer stringBuffer = new StringBuffer();
            String strNextToken = pathTokenizer.nextToken();
            try {
                stringBuffer.append(resolveFile(project, strNextToken).getPath());
            } catch (BuildException unused) {
                project.log("Dropping path element " + strNextToken + " as it is not valid relative to the project", 3);
            }
            for (int i = 0; i < stringBuffer.length(); i++) {
                translateFileSep(stringBuffer, i);
            }
            arrayList.add(stringBuffer.toString());
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    public static String translateFile(String str) {
        if (str == null) {
            return "";
        }
        StringBuffer stringBuffer = new StringBuffer(str);
        for (int i = 0; i < stringBuffer.length(); i++) {
            translateFileSep(stringBuffer, i);
        }
        return stringBuffer.toString();
    }

    protected static boolean translateFileSep(StringBuffer stringBuffer, int i) {
        if (stringBuffer.charAt(i) != '/' && stringBuffer.charAt(i) != '\\') {
            return false;
        }
        stringBuffer.setCharAt(i, File.separatorChar);
        return true;
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized int size() {
        if (isReference()) {
            return getRef().size();
        }
        dieOnCircularReference();
        Union union = this.union;
        return union == null ? 0 : assertFilesystemOnly(union).size();
    }

    @Override // org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        try {
            Path path = (Path) super.clone();
            Union union = this.union;
            if (union != null) {
                union = (Union) union.clone();
            }
            path.union = union;
            return path;
        } catch (CloneNotSupportedException e) {
            throw new BuildException(e);
        }
    }

    @Override // org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
        } else {
            Union union = this.union;
            if (union != null) {
                pushAndInvokeCircularReferenceCheck(union, stack, project);
            }
            setChecked(true);
        }
    }

    private static File resolveFile(Project project, String str) {
        return FileUtils.getFileUtils().resolveFile(project == null ? null : project.getBaseDir(), str);
    }

    public Path concatSystemClasspath() {
        return concatSystemClasspath("last");
    }

    public Path concatSystemClasspath(String str) {
        return concatSpecialPath(str, systemClasspath);
    }

    public Path concatSystemBootClasspath(String str) {
        return concatSpecialPath(str, systemBootClasspath);
    }

    private Path concatSpecialPath(String str, Path path) {
        String property;
        Path path2 = new Path(getProject());
        if (getProject() != null) {
            property = getProject().getProperty(MagicNames.BUILD_SYSCLASSPATH);
        } else {
            property = System.getProperty(MagicNames.BUILD_SYSCLASSPATH);
        }
        if (property != null) {
            str = property;
        }
        if ("only".equals(str)) {
            path2.addExisting(path, true);
        } else if ("first".equals(str)) {
            path2.addExisting(path, true);
            path2.addExisting(this);
        } else if ("ignore".equals(str)) {
            path2.addExisting(this);
        } else {
            if (!"last".equals(str)) {
                log("invalid value for build.sysclasspath: " + str, 1);
            }
            path2.addExisting(this);
            path2.addExisting(path, true);
        }
        return path2;
    }

    public void addJavaRuntime() {
        if (JavaEnvUtils.isKaffe()) {
            File file = new File(JavaEnvUtils.getJavaHome() + File.separator + "share" + File.separator + "kaffe");
            if (file.isDirectory()) {
                FileSet fileSet = new FileSet();
                fileSet.setDir(file);
                fileSet.setIncludes("*.jar");
                addFileset(fileSet);
            }
        } else if ("GNU libgcj".equals(System.getProperty(SystemProperties.JAVA_VM_NAME))) {
            addExisting(systemBootClasspath);
        }
        if (System.getProperty(SystemProperties.JAVA_VENDOR).toLowerCase(Locale.ENGLISH).contains(CompilerAdapterFactory.COMPILER_JVC_ALIAS)) {
            FileSet fileSet2 = new FileSet();
            fileSet2.setDir(new File(JavaEnvUtils.getJavaHome() + File.separator + "Packages"));
            fileSet2.setIncludes("*.ZIP");
            addFileset(fileSet2);
            return;
        }
        addExisting(new Path(null, JavaEnvUtils.getJavaHome() + File.separator + Launcher.ANT_PRIVATELIB + File.separator + "rt.jar"));
        addExisting(new Path(null, JavaEnvUtils.getJavaHome() + File.separator + "jre" + File.separator + Launcher.ANT_PRIVATELIB + File.separator + "rt.jar"));
        for (String str : Arrays.asList("jce", "jsse")) {
            addExisting(new Path(null, JavaEnvUtils.getJavaHome() + File.separator + Launcher.ANT_PRIVATELIB + File.separator + str + ".jar"));
            addExisting(new Path(null, JavaEnvUtils.getJavaHome() + File.separator + ".." + File.separator + "Classes" + File.separator + str + ".jar"));
        }
        Iterator it = Arrays.asList(ConfigConstants.CONFIG_CORE_SECTION, "graphics", "security", "server", StringLookupFactory.KEY_XML).iterator();
        while (it.hasNext()) {
            addExisting(new Path(null, JavaEnvUtils.getJavaHome() + File.separator + Launcher.ANT_PRIVATELIB + File.separator + ((String) it.next()) + ".jar"));
        }
        addExisting(new Path(null, JavaEnvUtils.getJavaHome() + File.separator + ".." + File.separator + "Classes" + File.separator + "classes.jar"));
        addExisting(new Path(null, JavaEnvUtils.getJavaHome() + File.separator + ".." + File.separator + "Classes" + File.separator + "ui.jar"));
    }

    public void addExtdirs(Path path) {
        if (path == null) {
            String property = System.getProperty(SystemProperties.JAVA_EXT_DIRS);
            if (property == null) {
                return;
            } else {
                path = new Path(getProject(), property);
            }
        }
        for (String str : path.list()) {
            File fileResolveFile = resolveFile(getProject(), str);
            if (fileResolveFile.exists() && fileResolveFile.isDirectory()) {
                FileSet fileSet = new FileSet();
                fileSet.setDir(fileResolveFile);
                fileSet.setIncludes(Marker.ANY_MARKER);
                addFileset(fileSet);
            }
        }
    }

    @Override // java.lang.Iterable
    public final synchronized Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        dieOnCircularReference();
        if (getPreserveBC()) {
            return new FileResourceIterator(getProject(), null, list());
        }
        Union union = this.union;
        return union == null ? Collections.emptySet().iterator() : assertFilesystemOnly(union).iterator();
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        dieOnCircularReference();
        assertFilesystemOnly(this.union);
        return true;
    }

    protected ResourceCollection assertFilesystemOnly(ResourceCollection resourceCollection) {
        if (resourceCollection == null || resourceCollection.isFilesystemOnly()) {
            return resourceCollection;
        }
        throw new BuildException("%s allows only filesystem resources.", getDataTypeName());
    }

    protected boolean delegateIteratorToList() {
        if (getClass().equals(Path.class)) {
            return false;
        }
        try {
            return !getClass().getMethod(HotDeploymentTool.ACTION_LIST, new Class[0]).getDeclaringClass().equals(Path.class);
        } catch (Exception unused) {
            return false;
        }
    }

    private synchronized boolean getPreserveBC() {
        if (this.preserveBC == null) {
            this.preserveBC = delegateIteratorToList() ? Boolean.TRUE : Boolean.FALSE;
        }
        return this.preserveBC.booleanValue();
    }

    private static boolean containsWildcards(String str) {
        return str != null && (str.contains(Marker.ANY_MARKER) || str.contains("?"));
    }

    private Path getRef() {
        return (Path) getCheckedRef(Path.class);
    }
}
