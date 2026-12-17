package org.apache.tools.ant.taskdefs;

import com.umeng.analytics.pro.bh;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.net.MalformedURLException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.StringTokenizer;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Collectors;
import kotlin.text.Typography;
import org.apache.commons.lang3.ClassUtils;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.optional.sos.SOSCmd;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.types.DirSet;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.PatternSet;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.selectors.SelectorUtils;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class Javadoc extends Task {
    private static final String LOAD_FRAME = "function loadFrames() {";
    private static final int LOAD_FRAME_LEN = 23;
    private String noqualifier;
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    static final String[] SCOPE_ELEMENTS = {"overview", "packages", "types", "constructors", "methods", "fields"};
    private final Commandline cmd = new Commandline();
    private boolean failOnError = false;
    private boolean failOnWarning = false;
    private Path sourcePath = null;
    private File destDir = null;
    private final List<SourceFile> sourceFiles = new Vector();
    private final List<PackageName> packageNames = new Vector();
    private final List<PackageName> excludePackageNames = new Vector(1);
    private final List<PackageName> moduleNames = new ArrayList();
    private boolean author = true;
    private boolean version = true;
    private DocletInfo doclet = null;
    private Path classpath = null;
    private Path bootclasspath = null;
    private Path modulePath = null;
    private Path moduleSourcePath = null;
    private String group = null;
    private String packageList = null;
    private final List<LinkArgument> links = new Vector();
    private final List<GroupArgument> groups = new Vector();
    private final List<Object> tags = new Vector();
    private boolean useDefaultExcludes = true;
    private Html doctitle = null;
    private Html header = null;
    private Html footer = null;
    private Html bottom = null;
    private boolean useExternalFile = false;
    private String source = null;
    private boolean linksource = false;
    private boolean breakiterator = false;
    private boolean includeNoSourcePackages = false;
    private String executable = null;
    private boolean docFilesSubDirs = false;
    private String excludeDocFilesSubDir = null;
    private String docEncoding = null;
    private boolean postProcessGeneratedJavadocs = true;
    private final ResourceCollectionContainer nestedSourceFiles = new ResourceCollectionContainer();
    private final List<DirSet> packageSets = new Vector();

    public class DocletParam {
        private String name;
        private String value;

        public DocletParam() {
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }

        public void setValue(String str) {
            this.value = str;
        }

        public String getValue() {
            return this.value;
        }
    }

    public static class ExtensionInfo extends ProjectComponent {
        private String name;
        private Path path;

        public void setName(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }

        public void setPath(Path path) {
            Path path2 = this.path;
            if (path2 == null) {
                this.path = path;
            } else {
                path2.append(path);
            }
        }

        public Path getPath() {
            return this.path;
        }

        public Path createPath() {
            if (this.path == null) {
                this.path = new Path(getProject());
            }
            return this.path.createPath();
        }

        public void setPathRef(Reference reference) {
            createPath().setRefid(reference);
        }
    }

    public class DocletInfo extends ExtensionInfo {
        private final List<DocletParam> params = new Vector();

        public DocletInfo() {
        }

        public DocletParam createParam() {
            DocletParam docletParam = Javadoc.this.new DocletParam();
            this.params.add(docletParam);
            return docletParam;
        }

        public Enumeration<DocletParam> getParams() {
            return Collections.enumeration(this.params);
        }
    }

    public static class PackageName {
        private String name;

        public void setName(String str) {
            this.name = str.trim();
        }

        public String getName() {
            return this.name;
        }

        public String toString() {
            return getName();
        }
    }

    public static class SourceFile {
        private File file;

        public SourceFile() {
        }

        public SourceFile(File file) {
            this.file = file;
        }

        public void setFile(File file) {
            this.file = file;
        }

        public File getFile() {
            return this.file;
        }
    }

    public static class Html {
        private final StringBuffer text = new StringBuffer();

        public void addText(String str) {
            this.text.append(str);
        }

        public String getText() {
            return this.text.substring(0);
        }
    }

    public static class AccessType extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"protected", "public", "package", "private"};
        }
    }

    public class ResourceCollectionContainer implements Iterable<ResourceCollection> {
        private final List<ResourceCollection> rcs = new ArrayList();

        public ResourceCollectionContainer() {
        }

        public void add(ResourceCollection resourceCollection) {
            this.rcs.add(resourceCollection);
        }

        @Override // java.lang.Iterable
        public Iterator<ResourceCollection> iterator() {
            return this.rcs.iterator();
        }
    }

    private void addArgIf(boolean z, String str) {
        if (z) {
            this.cmd.createArgument().setValue(str);
        }
    }

    private void addArgIfNotEmpty(String str, String str2) {
        if (str2 == null || str2.isEmpty()) {
            log("Warning: Leaving out empty argument '" + str + "'", 1);
        } else {
            this.cmd.createArgument().setValue(str);
            this.cmd.createArgument().setValue(str2);
        }
    }

    public void setUseExternalFile(boolean z) {
        this.useExternalFile = z;
    }

    public void setDefaultexcludes(boolean z) {
        this.useDefaultExcludes = z;
    }

    public void setMaxmemory(String str) {
        this.cmd.createArgument().setValue("-J-Xmx" + str);
    }

    public void setAdditionalparam(String str) {
        this.cmd.createArgument().setLine(str);
    }

    public Commandline.Argument createArg() {
        return this.cmd.createArgument();
    }

    public void setSourcepath(Path path) {
        Path path2 = this.sourcePath;
        if (path2 == null) {
            this.sourcePath = path;
        } else {
            path2.append(path);
        }
    }

    public Path createSourcepath() {
        if (this.sourcePath == null) {
            this.sourcePath = new Path(getProject());
        }
        return this.sourcePath.createPath();
    }

    public void setSourcepathRef(Reference reference) {
        createSourcepath().setRefid(reference);
    }

    public void setModulePath(Path path) {
        Path path2 = this.modulePath;
        if (path2 == null) {
            this.modulePath = path;
        } else {
            path2.append(path);
        }
    }

    public Path createModulePath() {
        if (this.modulePath == null) {
            this.modulePath = new Path(getProject());
        }
        return this.modulePath.createPath();
    }

    public void setModulePathref(Reference reference) {
        createModulePath().setRefid(reference);
    }

    public void setModuleSourcePath(Path path) {
        Path path2 = this.moduleSourcePath;
        if (path2 == null) {
            this.moduleSourcePath = path;
        } else {
            path2.append(path);
        }
    }

    public Path createModuleSourcePath() {
        if (this.moduleSourcePath == null) {
            this.moduleSourcePath = new Path(getProject());
        }
        return this.moduleSourcePath.createPath();
    }

    public void setModuleSourcePathref(Reference reference) {
        createModuleSourcePath().setRefid(reference);
    }

    public void setDestdir(File file) {
        this.destDir = file;
        this.cmd.createArgument().setValue("-d");
        this.cmd.createArgument().setFile(this.destDir);
    }

    public void setSourcefiles(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            SourceFile sourceFile = new SourceFile();
            sourceFile.setFile(getProject().resolveFile(strNextToken.trim()));
            addSource(sourceFile);
        }
    }

    public void addSource(SourceFile sourceFile) {
        this.sourceFiles.add(sourceFile);
    }

    public void setPackagenames(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            PackageName packageName = new PackageName();
            packageName.setName(strNextToken);
            addPackage(packageName);
        }
    }

    public void setModulenames(String str) {
        for (String str2 : str.split(",")) {
            PackageName packageName = new PackageName();
            packageName.setName(str2);
            addModule(packageName);
        }
    }

    public void addPackage(PackageName packageName) {
        this.packageNames.add(packageName);
    }

    public void addModule(PackageName packageName) {
        this.moduleNames.add(packageName);
    }

    public void setExcludePackageNames(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            PackageName packageName = new PackageName();
            packageName.setName(strNextToken);
            addExcludePackage(packageName);
        }
    }

    public void addExcludePackage(PackageName packageName) {
        this.excludePackageNames.add(packageName);
    }

    public void setOverview(File file) {
        this.cmd.createArgument().setValue("-overview");
        this.cmd.createArgument().setFile(file);
    }

    public void setPublic(boolean z) {
        addArgIf(z, "-public");
    }

    public void setProtected(boolean z) {
        addArgIf(z, "-protected");
    }

    public void setPackage(boolean z) {
        addArgIf(z, "-package");
    }

    public void setPrivate(boolean z) {
        addArgIf(z, "-private");
    }

    public void setAccess(AccessType accessType) {
        this.cmd.createArgument().setValue("-" + accessType.getValue());
    }

    public void setDoclet(String str) {
        if (this.doclet == null) {
            DocletInfo docletInfo = new DocletInfo();
            this.doclet = docletInfo;
            docletInfo.setProject(getProject());
        }
        this.doclet.setName(str);
    }

    public void setDocletPath(Path path) {
        if (this.doclet == null) {
            DocletInfo docletInfo = new DocletInfo();
            this.doclet = docletInfo;
            docletInfo.setProject(getProject());
        }
        this.doclet.setPath(path);
    }

    public void setDocletPathRef(Reference reference) {
        if (this.doclet == null) {
            DocletInfo docletInfo = new DocletInfo();
            this.doclet = docletInfo;
            docletInfo.setProject(getProject());
        }
        this.doclet.createPath().setRefid(reference);
    }

    public DocletInfo createDoclet() {
        if (this.doclet == null) {
            this.doclet = new DocletInfo();
        }
        return this.doclet;
    }

    public void addTaglet(ExtensionInfo extensionInfo) {
        this.tags.add(extensionInfo);
    }

    public void setOld(boolean z) {
        log("Javadoc 1.4 doesn't support the -1.1 switch anymore", 1);
    }

    public void setClasspath(Path path) {
        Path path2 = this.classpath;
        if (path2 == null) {
            this.classpath = path;
        } else {
            path2.append(path);
        }
    }

    public Path createClasspath() {
        if (this.classpath == null) {
            this.classpath = new Path(getProject());
        }
        return this.classpath.createPath();
    }

    public void setClasspathRef(Reference reference) {
        createClasspath().setRefid(reference);
    }

    public void setBootclasspath(Path path) {
        Path path2 = this.bootclasspath;
        if (path2 == null) {
            this.bootclasspath = path;
        } else {
            path2.append(path);
        }
    }

    public Path createBootclasspath() {
        if (this.bootclasspath == null) {
            this.bootclasspath = new Path(getProject());
        }
        return this.bootclasspath.createPath();
    }

    public void setBootClasspathRef(Reference reference) {
        createBootclasspath().setRefid(reference);
    }

    @Deprecated
    public void setExtdirs(String str) {
        this.cmd.createArgument().setValue("-extdirs");
        this.cmd.createArgument().setValue(str);
    }

    public void setExtdirs(Path path) {
        this.cmd.createArgument().setValue("-extdirs");
        this.cmd.createArgument().setPath(path);
    }

    public void setVerbose(boolean z) {
        addArgIf(z, SOSCmd.FLAG_VERBOSE);
    }

    public void setLocale(String str) {
        this.cmd.createArgument(true).setValue(str);
        this.cmd.createArgument(true).setValue("-locale");
    }

    public void setEncoding(String str) {
        this.cmd.createArgument().setValue("-encoding");
        this.cmd.createArgument().setValue(str);
    }

    public void setVersion(boolean z) {
        this.version = z;
    }

    public void setUse(boolean z) {
        addArgIf(z, "-use");
    }

    public void setAuthor(boolean z) {
        this.author = z;
    }

    public void setSplitindex(boolean z) {
        addArgIf(z, "-splitindex");
    }

    public void setWindowtitle(String str) {
        addArgIfNotEmpty("-windowtitle", str);
    }

    public void setDoctitle(String str) {
        Html html = new Html();
        html.addText(str);
        addDoctitle(html);
    }

    public void addDoctitle(Html html) {
        this.doctitle = html;
    }

    public void setHeader(String str) {
        Html html = new Html();
        html.addText(str);
        addHeader(html);
    }

    public void addHeader(Html html) {
        this.header = html;
    }

    public void setFooter(String str) {
        Html html = new Html();
        html.addText(str);
        addFooter(html);
    }

    public void addFooter(Html html) {
        this.footer = html;
    }

    public void setBottom(String str) {
        Html html = new Html();
        html.addText(str);
        addBottom(html);
    }

    public void addBottom(Html html) {
        this.bottom = html;
    }

    public void setLinkoffline(String str) {
        LinkArgument linkArgumentCreateLink = createLink();
        linkArgumentCreateLink.setOffline(true);
        if (str.trim().isEmpty()) {
            throw new BuildException("The linkoffline attribute must include a URL and a package-list file location separated by a space");
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str, StringUtils.SPACE, false);
        linkArgumentCreateLink.setHref(stringTokenizer.nextToken());
        if (!stringTokenizer.hasMoreTokens()) {
            throw new BuildException("The linkoffline attribute must include a URL and a package-list file location separated by a space");
        }
        linkArgumentCreateLink.setPackagelistLoc(getProject().resolveFile(stringTokenizer.nextToken()));
    }

    public void setGroup(String str) {
        this.group = str;
    }

    public void setLink(String str) {
        createLink().setHref(str);
    }

    public void setNodeprecated(boolean z) {
        addArgIf(z, "-nodeprecated");
    }

    public void setNodeprecatedlist(boolean z) {
        addArgIf(z, "-nodeprecatedlist");
    }

    public void setNotree(boolean z) {
        addArgIf(z, "-notree");
    }

    public void setNoindex(boolean z) {
        addArgIf(z, "-noindex");
    }

    public void setNohelp(boolean z) {
        addArgIf(z, "-nohelp");
    }

    public void setNonavbar(boolean z) {
        addArgIf(z, "-nonavbar");
    }

    public void setSerialwarn(boolean z) {
        addArgIf(z, "-serialwarn");
    }

    public void setStylesheetfile(File file) {
        this.cmd.createArgument().setValue("-stylesheetfile");
        this.cmd.createArgument().setFile(file);
    }

    public void setHelpfile(File file) {
        this.cmd.createArgument().setValue("-helpfile");
        this.cmd.createArgument().setFile(file);
    }

    public void setDocencoding(String str) {
        this.cmd.createArgument().setValue("-docencoding");
        this.cmd.createArgument().setValue(str);
        this.docEncoding = str;
    }

    public void setPackageList(String str) {
        this.packageList = str;
    }

    public LinkArgument createLink() {
        LinkArgument linkArgument = new LinkArgument();
        this.links.add(linkArgument);
        return linkArgument;
    }

    public class LinkArgument {
        private String href;
        private File packagelistLoc;
        private URL packagelistURL;
        private boolean offline = false;
        private boolean resolveLink = false;

        public LinkArgument() {
        }

        public void setHref(String str) {
            this.href = str;
        }

        public String getHref() {
            return this.href;
        }

        public void setPackagelistLoc(File file) {
            this.packagelistLoc = file;
        }

        public File getPackagelistLoc() {
            return this.packagelistLoc;
        }

        public void setPackagelistURL(URL url) {
            this.packagelistURL = url;
        }

        public URL getPackagelistURL() {
            return this.packagelistURL;
        }

        public void setOffline(boolean z) {
            this.offline = z;
        }

        public boolean isLinkOffline() {
            return this.offline;
        }

        public void setResolveLink(boolean z) {
            this.resolveLink = z;
        }

        public boolean shouldResolveLink() {
            return this.resolveLink;
        }
    }

    public TagArgument createTag() {
        TagArgument tagArgument = new TagArgument();
        this.tags.add(tagArgument);
        return tagArgument;
    }

    public class TagArgument extends FileSet {
        private String name = null;
        private boolean enabled = true;
        private String scope = bh.ay;

        public TagArgument() {
        }

        public void setName(String str) {
            this.name = str;
        }

        public void setScope(String str) throws BuildException {
            String lowerCase = str.toLowerCase(Locale.ENGLISH);
            int length = Javadoc.SCOPE_ELEMENTS.length;
            boolean[] zArr = new boolean[length];
            StringTokenizer stringTokenizer = new StringTokenizer(lowerCase, ",");
            boolean z = false;
            boolean z2 = false;
            while (stringTokenizer.hasMoreTokens()) {
                String strTrim = stringTokenizer.nextToken().trim();
                if ("all".equals(strTrim)) {
                    if (z2) {
                        getProject().log("Repeated tag scope element: all", 3);
                    }
                    z2 = true;
                } else {
                    int i = 0;
                    while (i < Javadoc.SCOPE_ELEMENTS.length && !Javadoc.SCOPE_ELEMENTS[i].equals(strTrim)) {
                        i++;
                    }
                    if (i == Javadoc.SCOPE_ELEMENTS.length) {
                        throw new BuildException("Unrecognised scope element: %s", strTrim);
                    }
                    if (zArr[i]) {
                        getProject().log("Repeated tag scope element: " + strTrim, 3);
                    }
                    zArr[i] = true;
                    z = true;
                }
            }
            if (z && z2) {
                throw new BuildException("Mixture of \"all\" and other scope elements in tag parameter.");
            }
            if (!z && !z2) {
                throw new BuildException("No scope elements specified in tag parameter.");
            }
            if (z2) {
                this.scope = bh.ay;
                return;
            }
            StringBuilder sb = new StringBuilder(length);
            for (int i2 = 0; i2 < length; i2++) {
                if (zArr[i2]) {
                    sb.append(Javadoc.SCOPE_ELEMENTS[i2].charAt(0));
                }
            }
            this.scope = sb.toString();
        }

        public void setEnabled(boolean z) {
            this.enabled = z;
        }

        public String getParameter() throws BuildException {
            String str = this.name;
            if (str == null || str.isEmpty()) {
                throw new BuildException("No name specified for custom tag.");
            }
            if (getDescription() != null) {
                return this.name + ":" + (this.enabled ? "" : "X") + this.scope + ":" + getDescription();
            }
            if (this.enabled && bh.ay.equals(this.scope)) {
                return this.name;
            }
            return this.name + ":" + (this.enabled ? "" : "X") + this.scope;
        }
    }

    public GroupArgument createGroup() {
        GroupArgument groupArgument = new GroupArgument();
        this.groups.add(groupArgument);
        return groupArgument;
    }

    public class GroupArgument {
        private final List<PackageName> packages = new Vector();
        private Html title;

        public GroupArgument() {
        }

        public void setTitle(String str) {
            Html html = new Html();
            html.addText(str);
            addTitle(html);
        }

        public void addTitle(Html html) {
            this.title = html;
        }

        public String getTitle() {
            Html html = this.title;
            if (html != null) {
                return html.getText();
            }
            return null;
        }

        public void setPackages(String str) {
            StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
            while (stringTokenizer.hasMoreTokens()) {
                String strNextToken = stringTokenizer.nextToken();
                PackageName packageName = new PackageName();
                packageName.setName(strNextToken);
                addPackage(packageName);
            }
        }

        public void addPackage(PackageName packageName) {
            this.packages.add(packageName);
        }

        public String getPackages() {
            return (String) this.packages.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.Javadoc$GroupArgument$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((Javadoc.PackageName) obj).toString();
                }
            }).collect(Collectors.joining(":"));
        }
    }

    public void setCharset(String str) {
        addArgIfNotEmpty("-charset", str);
    }

    public void setFailonerror(boolean z) {
        this.failOnError = z;
    }

    public void setFailonwarning(boolean z) {
        this.failOnWarning = z;
    }

    public void setSource(String str) {
        this.source = str;
    }

    public void setExecutable(String str) {
        this.executable = str;
    }

    public void addPackageset(DirSet dirSet) {
        this.packageSets.add(dirSet);
    }

    public void addFileset(FileSet fileSet) {
        createSourceFiles().add(fileSet);
    }

    public ResourceCollectionContainer createSourceFiles() {
        return this.nestedSourceFiles;
    }

    public void setLinksource(boolean z) {
        this.linksource = z;
    }

    public void setBreakiterator(boolean z) {
        this.breakiterator = z;
    }

    public void setNoqualifier(String str) {
        this.noqualifier = str;
    }

    public void setIncludeNoSourcePackages(boolean z) {
        this.includeNoSourcePackages = z;
    }

    public void setDocFilesSubDirs(boolean z) {
        this.docFilesSubDirs = z;
    }

    public void setExcludeDocFilesSubDir(String str) {
        this.excludeDocFilesSubDir = str;
    }

    public void setPostProcessGeneratedJavadocs(boolean z) {
        this.postProcessGeneratedJavadocs = z;
    }

    /* JADX WARN: Code duplicated, block: B:76:0x01db A[Catch: all -> 0x01cd, TRY_ENTER, TryCatch #7 {all -> 0x01cd, blocks: (B:30:0x00ec, B:32:0x00fb, B:76:0x01db, B:77:0x01de, B:78:0x01e9), top: B:85:0x00ec }] */
    @Override // org.apache.tools.ant.Task
    public void execute() throws Throwable {
        FileWriter fileWriter;
        File file;
        BufferedWriter bufferedWriter;
        checkTaskName();
        Vector vector = new Vector();
        Path path = new Path(getProject());
        checkPackageAndSourcePath();
        Path path2 = this.sourcePath;
        if (path2 != null) {
            path.addExisting(path2);
        }
        parsePackages(vector, path);
        checkPackages(vector, path);
        ArrayList arrayList = new ArrayList(this.sourceFiles);
        addSourceFiles(arrayList);
        checkPackagesToDoc(vector, arrayList);
        log("Generating Javadoc", 2);
        Commandline commandline = (Commandline) this.cmd.clone();
        String str = this.executable;
        if (str != null) {
            commandline.setExecutable(str);
        } else {
            commandline.setExecutable(JavaEnvUtils.getJdkExecutable("javadoc"));
        }
        generalJavadocArguments(commandline);
        doSourcePath(commandline, path);
        doDoclet(commandline);
        doBootPath(commandline);
        doLinks(commandline);
        doGroup(commandline);
        doGroups(commandline);
        doDocFilesSubDirs(commandline);
        doModuleArguments(commandline);
        doTags(commandline);
        doSource(commandline);
        doLinkSource(commandline);
        doNoqualifier(commandline);
        if (this.breakiterator) {
            commandline.createArgument().setValue("-breakiterator");
        }
        if (this.useExternalFile) {
            writeExternalArgs(commandline);
        }
        File file2 = null;
        FileWriter fileWriter2 = null;
        try {
            try {
                if (this.useExternalFile) {
                    File fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), "javadoc", "", null, true, true);
                    try {
                        commandline.createArgument().setValue("@" + fileCreateTempFile.getAbsolutePath());
                        FileWriter fileWriter3 = new FileWriter(fileCreateTempFile.getAbsolutePath(), true);
                        try {
                            file = fileCreateTempFile;
                            fileWriter = fileWriter3;
                            bufferedWriter = new BufferedWriter(fileWriter3);
                        } catch (IOException e) {
                            e = e;
                            file2 = fileCreateTempFile;
                            fileWriter = fileWriter3;
                            if (file2 != null) {
                                file2.delete();
                            }
                            throw new BuildException("Error creating temporary file", e, getLocation());
                        } catch (Throwable th) {
                            th = th;
                            fileWriter2 = fileWriter3;
                            FileUtils.close((Writer) fileWriter2);
                            throw th;
                        }
                    } catch (IOException e2) {
                        e = e2;
                        fileWriter = null;
                        file2 = fileCreateTempFile;
                    }
                } else {
                    file = null;
                    fileWriter = null;
                    bufferedWriter = null;
                }
                try {
                    try {
                        doSourceAndPackageNames(commandline, vector, arrayList, this.useExternalFile, file, bufferedWriter);
                        if (this.useExternalFile) {
                            bufferedWriter.flush();
                        }
                        FileUtils.close((Writer) fileWriter);
                        if (this.packageList != null) {
                            commandline.createArgument().setValue("@" + this.packageList);
                        }
                        log(commandline.describeCommand(), 3);
                        log("Javadoc execution", 2);
                        JavadocOutputStream javadocOutputStream = new JavadocOutputStream(2);
                        JavadocOutputStream javadocOutputStream2 = new JavadocOutputStream(1);
                        Execute execute = new Execute(new PumpStreamHandler(javadocOutputStream, javadocOutputStream2));
                        execute.setAntRun(getProject());
                        execute.setWorkingDirectory(null);
                        try {
                            try {
                                execute.setCommandline(commandline.getCommandline());
                                int iExecute = execute.execute();
                                if (iExecute != 0 && this.failOnError) {
                                    throw new BuildException("Javadoc returned " + iExecute, getLocation());
                                }
                                if (this.failOnWarning && (javadocOutputStream.sawWarnings() || javadocOutputStream2.sawWarnings())) {
                                    throw new BuildException("Javadoc issued warnings.", getLocation());
                                }
                                postProcessGeneratedJavadocs();
                                if (file != null) {
                                    file.delete();
                                }
                                javadocOutputStream.logFlush();
                                javadocOutputStream2.logFlush();
                                FileUtils.close((OutputStream) javadocOutputStream);
                                FileUtils.close((OutputStream) javadocOutputStream2);
                            } catch (Throwable th2) {
                                if (file != null) {
                                    file.delete();
                                }
                                javadocOutputStream.logFlush();
                                javadocOutputStream2.logFlush();
                                FileUtils.close((OutputStream) javadocOutputStream);
                                FileUtils.close((OutputStream) javadocOutputStream2);
                                throw th2;
                            }
                        } catch (IOException e3) {
                            throw new BuildException("Javadoc failed: " + e3, e3, getLocation());
                        }
                    } catch (IOException e4) {
                        e = e4;
                        file2 = file;
                        if (file2 != null) {
                            file2.delete();
                        }
                        throw new BuildException("Error creating temporary file", e, getLocation());
                    }
                } catch (Throwable th3) {
                    th = th3;
                    fileWriter2 = fileWriter;
                    FileUtils.close((Writer) fileWriter2);
                    throw th;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (IOException e5) {
            e = e5;
            fileWriter = null;
        }
    }

    private void checkTaskName() {
        if ("javadoc2".equals(getTaskType())) {
            log("Warning: the task name <javadoc2> is deprecated. Use <javadoc> instead.", 1);
        }
    }

    private void checkPackageAndSourcePath() {
        if (this.packageList != null && this.sourcePath == null) {
            throw new BuildException("sourcePath attribute must be set when specifying packagelist.");
        }
    }

    private void checkPackages(List<String> list, Path path) {
        if (!list.isEmpty() && path.isEmpty()) {
            throw new BuildException("sourcePath attribute must be set when specifying package names.");
        }
    }

    private void checkPackagesToDoc(List<String> list, List<SourceFile> list2) {
        if (this.packageList == null && list.isEmpty() && list2.isEmpty() && this.moduleNames.isEmpty()) {
            throw new BuildException("No source files, no packages and no modules have been specified.");
        }
    }

    private void doSourcePath(Commandline commandline, Path path) {
        if (path.isEmpty()) {
            return;
        }
        commandline.createArgument().setValue("-sourcepath");
        commandline.createArgument().setPath(path);
    }

    private void generalJavadocArguments(Commandline commandline) {
        if (this.doctitle != null) {
            commandline.createArgument().setValue("-doctitle");
            commandline.createArgument().setValue(expand(this.doctitle.getText()));
        }
        if (this.header != null) {
            commandline.createArgument().setValue("-header");
            commandline.createArgument().setValue(expand(this.header.getText()));
        }
        if (this.footer != null) {
            commandline.createArgument().setValue("-footer");
            commandline.createArgument().setValue(expand(this.footer.getText()));
        }
        if (this.bottom != null) {
            commandline.createArgument().setValue("-bottom");
            commandline.createArgument().setValue(expand(this.bottom.getText()));
        }
        Path path = this.classpath;
        if (path == null) {
            this.classpath = new Path(getProject()).concatSystemClasspath("last");
        } else {
            this.classpath = path.concatSystemClasspath("ignore");
        }
        if (this.classpath.size() > 0) {
            commandline.createArgument().setValue("-classpath");
            commandline.createArgument().setPath(this.classpath);
        }
        if (this.version && this.doclet == null) {
            commandline.createArgument().setValue("-version");
        }
        if (this.author && this.doclet == null) {
            commandline.createArgument().setValue("-author");
        }
        if (this.doclet == null && this.destDir == null) {
            throw new BuildException("destdir attribute must be set!");
        }
    }

    private void doDoclet(Commandline commandline) {
        DocletInfo docletInfo = this.doclet;
        if (docletInfo != null) {
            if (docletInfo.getName() == null) {
                throw new BuildException("The doclet name must be specified.", getLocation());
            }
            commandline.createArgument().setValue("-doclet");
            commandline.createArgument().setValue(this.doclet.getName());
            if (this.doclet.getPath() != null) {
                Path pathConcatSystemClasspath = this.doclet.getPath().concatSystemClasspath("ignore");
                if (pathConcatSystemClasspath.size() != 0) {
                    commandline.createArgument().setValue("-docletpath");
                    commandline.createArgument().setPath(pathConcatSystemClasspath);
                }
            }
            for (DocletParam docletParam : Collections.list(this.doclet.getParams())) {
                if (docletParam.getName() == null) {
                    throw new BuildException("Doclet parameters must have a name");
                }
                commandline.createArgument().setValue(docletParam.getName());
                if (docletParam.getValue() != null) {
                    commandline.createArgument().setValue(docletParam.getValue());
                }
            }
        }
    }

    private void writeExternalArgs(Commandline commandline) {
        File fileCreateTempFile = null;
        try {
            fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), "javadocOptions", "", null, true, true);
            String[] arguments = commandline.getArguments();
            commandline.clearArgs();
            commandline.createArgument().setValue("@" + fileCreateTempFile.getAbsolutePath());
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(fileCreateTempFile.getAbsolutePath(), true));
            try {
                for (String str : arguments) {
                    if (str.startsWith("-J-")) {
                        commandline.createArgument().setValue(str);
                    } else if (str.startsWith("-")) {
                        bufferedWriter.write(str);
                        bufferedWriter.write(StringUtils.SPACE);
                    } else {
                        bufferedWriter.write(quoteString(str));
                        bufferedWriter.newLine();
                    }
                }
                bufferedWriter.close();
            } catch (Throwable th) {
                try {
                    bufferedWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            if (fileCreateTempFile != null) {
                fileCreateTempFile.delete();
            }
            throw new BuildException("Error creating or writing temporary file for javadoc options", e, getLocation());
        }
    }

    private void doBootPath(Commandline commandline) {
        Path path = new Path(getProject());
        Path path2 = this.bootclasspath;
        if (path2 != null) {
            path.append(path2);
        }
        Path pathConcatSystemBootClasspath = path.concatSystemBootClasspath("ignore");
        if (pathConcatSystemBootClasspath.size() > 0) {
            commandline.createArgument().setValue("-bootclasspath");
            commandline.createArgument().setPath(pathConcatSystemBootClasspath);
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x005b  */
    private void doLinks(Commandline commandline) {
        String href;
        for (LinkArgument linkArgument : this.links) {
            if (linkArgument.getHref() == null || linkArgument.getHref().isEmpty()) {
                log("No href was given for the link - skipping", 3);
            } else {
                if (linkArgument.shouldResolveLink()) {
                    File fileResolveFile = getProject().resolveFile(linkArgument.getHref());
                    if (fileResolveFile.exists()) {
                        try {
                            href = FILE_UTILS.getFileURL(fileResolveFile).toExternalForm();
                        } catch (MalformedURLException unused) {
                            log("Warning: link location was invalid " + fileResolveFile, 1);
                            href = null;
                        }
                    } else {
                        href = null;
                    }
                } else {
                    href = null;
                }
                if (href == null) {
                    try {
                        new URL(new URL("file://."), linkArgument.getHref());
                        href = linkArgument.getHref();
                    } catch (MalformedURLException unused2) {
                        log("Link href \"" + linkArgument.getHref() + "\" is not a valid url - skipping link", 1);
                    }
                }
                if (linkArgument.isLinkOffline()) {
                    File packagelistLoc = linkArgument.getPackagelistLoc();
                    URL packagelistURL = linkArgument.getPackagelistURL();
                    if (packagelistLoc == null && packagelistURL == null) {
                        throw new BuildException("The package list location for link " + linkArgument.getHref() + " must be provided because the link is offline");
                    }
                    if (packagelistLoc != null) {
                        if (new File(packagelistLoc, "package-list").exists()) {
                            try {
                                packagelistURL = FILE_UTILS.getFileURL(packagelistLoc);
                            } catch (MalformedURLException unused3) {
                                log("Warning: Package list location was invalid " + packagelistLoc, 1);
                            }
                        } else {
                            log("Warning: No package list was found at " + packagelistLoc, 3);
                        }
                    }
                    if (packagelistURL != null) {
                        commandline.createArgument().setValue("-linkoffline");
                        commandline.createArgument().setValue(href);
                        commandline.createArgument().setValue(packagelistURL.toExternalForm());
                    }
                } else {
                    commandline.createArgument().setValue("-link");
                    commandline.createArgument().setValue(href);
                }
            }
        }
    }

    private void doGroup(Commandline commandline) {
        if (this.group != null) {
            StringTokenizer stringTokenizer = new StringTokenizer(this.group, ",", false);
            while (stringTokenizer.hasMoreTokens()) {
                String strTrim = stringTokenizer.nextToken().trim();
                int iIndexOf = strTrim.indexOf(32);
                if (iIndexOf > 0) {
                    String strSubstring = strTrim.substring(0, iIndexOf);
                    String strSubstring2 = strTrim.substring(iIndexOf + 1);
                    commandline.createArgument().setValue("-group");
                    commandline.createArgument().setValue(strSubstring);
                    commandline.createArgument().setValue(strSubstring2);
                }
            }
        }
    }

    private void doGroups(Commandline commandline) {
        for (GroupArgument groupArgument : this.groups) {
            String title = groupArgument.getTitle();
            String packages = groupArgument.getPackages();
            if (title == null || packages == null) {
                throw new BuildException("The title and packages must be specified for group elements.");
            }
            commandline.createArgument().setValue("-group");
            commandline.createArgument().setValue(expand(title));
            commandline.createArgument().setValue(packages);
        }
    }

    private void doNoqualifier(Commandline commandline) {
        if (this.noqualifier == null || this.doclet != null) {
            return;
        }
        commandline.createArgument().setValue("-noqualifier");
        commandline.createArgument().setValue(this.noqualifier);
    }

    private void doLinkSource(Commandline commandline) {
        if (this.linksource && this.doclet == null) {
            commandline.createArgument().setValue("-linksource");
        }
    }

    private void doSource(Commandline commandline) {
        String property = this.source;
        if (property == null) {
            property = getProject().getProperty(MagicNames.BUILD_JAVAC_SOURCE);
        }
        if (property != null) {
            commandline.createArgument().setValue("-source");
            commandline.createArgument().setValue(property);
        }
    }

    private void doTags(final Commandline commandline) {
        for (Object obj : this.tags) {
            if (obj instanceof TagArgument) {
                TagArgument tagArgument = (TagArgument) obj;
                File dir = tagArgument.getDir(getProject());
                if (dir == null) {
                    commandline.createArgument().setValue("-tag");
                    commandline.createArgument().setValue(tagArgument.getParameter());
                } else {
                    for (String str : tagArgument.getDirectoryScanner(getProject()).getIncludedFiles()) {
                        File file = new File(dir, str);
                        try {
                            BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
                            try {
                                bufferedReader.lines().forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Javadoc$$ExternalSyntheticLambda6
                                    @Override // java.util.function.Consumer
                                    public final void accept(Object obj2) {
                                        Javadoc.lambda$doTags$0(commandline, (String) obj2);
                                    }
                                });
                                bufferedReader.close();
                            } catch (Throwable th) {
                                try {
                                    bufferedReader.close();
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                }
                                throw th;
                            }
                        } catch (IOException e) {
                            throw new BuildException("Couldn't read tag file from " + file.getAbsolutePath(), e);
                        }
                    }
                }
            } else {
                ExtensionInfo extensionInfo = (ExtensionInfo) obj;
                commandline.createArgument().setValue("-taglet");
                commandline.createArgument().setValue(extensionInfo.getName());
                if (extensionInfo.getPath() != null) {
                    Path pathConcatSystemClasspath = extensionInfo.getPath().concatSystemClasspath("ignore");
                    if (!pathConcatSystemClasspath.isEmpty()) {
                        commandline.createArgument().setValue("-tagletpath");
                        commandline.createArgument().setPath(pathConcatSystemClasspath);
                    }
                }
            }
        }
    }

    static /* synthetic */ void lambda$doTags$0(Commandline commandline, String str) {
        commandline.createArgument().setValue("-tag");
        commandline.createArgument().setValue(str);
    }

    private void doDocFilesSubDirs(Commandline commandline) {
        if (this.docFilesSubDirs) {
            commandline.createArgument().setValue("-docfilessubdirs");
            String str = this.excludeDocFilesSubDir;
            if (str == null || str.trim().isEmpty()) {
                return;
            }
            commandline.createArgument().setValue("-excludedocfilessubdir");
            commandline.createArgument().setValue(this.excludeDocFilesSubDir);
        }
    }

    private void doSourceAndPackageNames(Commandline commandline, List<String> list, List<SourceFile> list2, boolean z, File file, BufferedWriter bufferedWriter) throws IOException {
        for (String str : list) {
            if (z) {
                bufferedWriter.write(str);
                bufferedWriter.newLine();
            } else {
                commandline.createArgument().setValue(str);
            }
        }
        Iterator<SourceFile> it = list2.iterator();
        while (it.hasNext()) {
            String absolutePath = it.next().getFile().getAbsolutePath();
            if (z) {
                if (absolutePath.contains(StringUtils.SPACE)) {
                    if (File.separatorChar == '\\') {
                        absolutePath = absolutePath.replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
                    }
                    bufferedWriter.write("\"" + absolutePath + "\"");
                } else {
                    bufferedWriter.write(absolutePath);
                }
                bufferedWriter.newLine();
            } else {
                commandline.createArgument().setValue(absolutePath);
            }
        }
    }

    private String quoteString(String str) {
        if (!containsWhitespace(str) && !str.contains("'") && !str.contains("\"")) {
            return str;
        }
        if (!str.contains("'")) {
            return quoteString(str, '\'');
        }
        return quoteString(str, Typography.quote);
    }

    private boolean containsWhitespace(String str) {
        for (char c : str.toCharArray()) {
            if (Character.isWhitespace(c)) {
                return true;
            }
        }
        return false;
    }

    private String quoteString(String str, char c) {
        StringBuilder sb = new StringBuilder(str.length() * 2);
        sb.append(c);
        boolean z = false;
        for (char c2 : str.toCharArray()) {
            if (c2 == c) {
                sb.append('\\').append(c2);
            } else if (c2 != '\n') {
                if (c2 == '\r') {
                    sb.append("\\\r");
                    z = true;
                } else if (c2 == '\\') {
                    sb.append("\\\\");
                } else {
                    sb.append(c2);
                }
            } else if (!z) {
                sb.append("\\\n");
            } else {
                sb.append("\n");
            }
            z = false;
        }
        sb.append(c);
        return sb.toString();
    }

    private void addSourceFiles(List<SourceFile> list) {
        ResourceCollection resourceCollection;
        FileSet fileSet;
        for (ResourceCollection resourceCollection2 : this.nestedSourceFiles) {
            if (!resourceCollection2.isFilesystemOnly()) {
                throw new BuildException("only file system based resources are supported by javadoc");
            }
            if (resourceCollection2 instanceof FileSet) {
                FileSet fileSet2 = (FileSet) resourceCollection2;
                if (!fileSet2.hasPatterns() && !fileSet2.hasSelectors()) {
                    fileSet = (FileSet) fileSet2.clone();
                    fileSet.createInclude().setName("**/*.java");
                    if (this.includeNoSourcePackages) {
                        resourceCollection = resourceCollection2;
                        resourceCollection = resourceCollection2;
                        resourceCollection = resourceCollection2;
                        resourceCollection = fileSet;
                        fileSet.createInclude().setName("**/package.html");
                        resourceCollection = fileSet;
                    }
                }
            }
            resourceCollection = resourceCollection2;
            resourceCollection = resourceCollection2;
            resourceCollection = resourceCollection2;
            resourceCollection = fileSet;
            resourceCollection = resourceCollection2;
            resourceCollection = resourceCollection2;
            resourceCollection = resourceCollection2;
            resourceCollection = resourceCollection2;
            resourceCollection = resourceCollection2;
            resourceCollection = resourceCollection2;
            Iterator it = resourceCollection.iterator();
            while (it.hasNext()) {
                list.add(new SourceFile(((FileProvider) ((Resource) it.next()).as(FileProvider.class)).getFile()));
            }
        }
    }

    private void parsePackages(List<String> list, Path path) {
        HashSet hashSet = new HashSet();
        ArrayList<DirSet> arrayList = new ArrayList(this.packageSets);
        if (this.sourcePath != null) {
            final PatternSet patternSet = new PatternSet();
            patternSet.setProject(getProject());
            if (this.packageNames.isEmpty()) {
                patternSet.createInclude().setName(SelectorUtils.DEEP_TREE_MATCH);
            } else {
                this.packageNames.stream().map(new Javadoc$$ExternalSyntheticLambda0()).map(new Function() { // from class: org.apache.tools.ant.taskdefs.Javadoc$$ExternalSyntheticLambda1
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return ((String) obj).replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR).replaceFirst("\\*$", SelectorUtils.DEEP_TREE_MATCH);
                    }
                }).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Javadoc$$ExternalSyntheticLambda2
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        patternSet.createInclude().setName((String) obj);
                    }
                });
            }
            this.excludePackageNames.stream().map(new Javadoc$$ExternalSyntheticLambda0()).map(new Function() { // from class: org.apache.tools.ant.taskdefs.Javadoc$$ExternalSyntheticLambda3
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((String) obj).replace(ClassUtils.PACKAGE_SEPARATOR_CHAR, FastIgnoreRule.PATH_SEPARATOR).replaceFirst("\\*$", SelectorUtils.DEEP_TREE_MATCH);
                }
            }).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Javadoc$$ExternalSyntheticLambda4
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    patternSet.createExclude().setName((String) obj);
                }
            });
            for (String str : this.sourcePath.list()) {
                File file = new File(str);
                if (file.isDirectory()) {
                    DirSet dirSet = new DirSet();
                    dirSet.setProject(getProject());
                    dirSet.setDefaultexcludes(this.useDefaultExcludes);
                    dirSet.setDir(file);
                    dirSet.createPatternSet().addConfiguredPatternset(patternSet);
                    arrayList.add(dirSet);
                } else {
                    log("Skipping " + str + " since it is no directory.", 1);
                }
            }
        }
        for (DirSet dirSet2 : arrayList) {
            File dir = dirSet2.getDir(getProject());
            log("scanning " + dir + " for packages.", 4);
            boolean z = false;
            for (String str2 : dirSet2.getDirectoryScanner(getProject()).getIncludedDirectories()) {
                if (new File(dir, str2).list(new FilenameFilter() { // from class: org.apache.tools.ant.taskdefs.Javadoc$$ExternalSyntheticLambda5
                    @Override // java.io.FilenameFilter
                    public final boolean accept(File file2, String str3) {
                        return this.f$0.m2071lambda$parsePackages$5$orgapachetoolsanttaskdefsJavadoc(file2, str3);
                    }
                }).length > 0) {
                    if (str2.isEmpty()) {
                        log(dir + " contains source files in the default package, you must specify them as source files not packages.", 1);
                    } else {
                        String strReplace = str2.replace(File.separatorChar, ClassUtils.PACKAGE_SEPARATOR_CHAR);
                        if (!hashSet.contains(strReplace)) {
                            hashSet.add(strReplace);
                            list.add(strReplace);
                        }
                        z = true;
                    }
                }
            }
            if (z) {
                path.createPathElement().setLocation(dir);
            } else {
                log(dir + " doesn't contain any packages, dropping it.", 3);
            }
        }
    }

    /* JADX INFO: renamed from: lambda$parsePackages$5$org-apache-tools-ant-taskdefs-Javadoc, reason: not valid java name */
    /* synthetic */ boolean m2071lambda$parsePackages$5$orgapachetoolsanttaskdefsJavadoc(File file, String str) {
        return str.endsWith(".java") || (this.includeNoSourcePackages && str.equals("package.html"));
    }

    private void postProcessGeneratedJavadocs() throws IOException {
        if (this.postProcessGeneratedJavadocs) {
            File file = this.destDir;
            if (file != null && !file.isDirectory()) {
                log("No javadoc created, no need to post-process anything", 3);
                return;
            }
            InputStream resourceAsStream = Javadoc.class.getResourceAsStream("javadoc-frame-injections-fix.txt");
            if (resourceAsStream == null) {
                throw new FileNotFoundException("Missing resource 'javadoc-frame-injections-fix.txt' in classpath.");
            }
            try {
                String strTrim = fixLineFeeds(FileUtils.readFully(new InputStreamReader(resourceAsStream, StandardCharsets.US_ASCII))).trim();
                FileUtils.close(resourceAsStream);
                DirectoryScanner directoryScanner = new DirectoryScanner();
                directoryScanner.setBasedir(this.destDir);
                directoryScanner.setCaseSensitive(false);
                directoryScanner.setIncludes(new String[]{"**/index.html", "**/index.htm", "**/toc.html", "**/toc.htm"});
                directoryScanner.addDefaultExcludes();
                directoryScanner.scan();
                int iPostProcess = 0;
                for (String str : directoryScanner.getIncludedFiles()) {
                    iPostProcess += postProcess(new File(this.destDir, str), strTrim);
                }
                if (iPostProcess > 0) {
                    log("Patched " + iPostProcess + " link injection vulnerable javadocs", 2);
                }
            } catch (Throwable th) {
                FileUtils.close(resourceAsStream);
                throw th;
            }
        }
    }

    private int postProcess(File file, String str) throws IOException {
        String defaultEncoding = this.docEncoding;
        if (defaultEncoding == null) {
            defaultEncoding = FILE_UTILS.getDefaultEncoding();
        }
        InputStreamReader inputStreamReader = new InputStreamReader(Files.newInputStream(file.toPath(), new OpenOption[0]), defaultEncoding);
        try {
            String strFixLineFeeds = fixLineFeeds(FileUtils.safeReadFully(inputStreamReader));
            inputStreamReader.close();
            if (!strFixLineFeeds.contains("function validURL(url) {")) {
                String strPatchContent = patchContent(strFixLineFeeds, str);
                if (!strPatchContent.equals(strFixLineFeeds)) {
                    OutputStreamWriter outputStreamWriter = new OutputStreamWriter(Files.newOutputStream(file.toPath(), new OpenOption[0]), defaultEncoding);
                    try {
                        outputStreamWriter.write(strPatchContent);
                        outputStreamWriter.close();
                        outputStreamWriter.close();
                        return 1;
                    } catch (Throwable th) {
                        try {
                            outputStreamWriter.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                }
            }
            return 0;
        } catch (Throwable th3) {
            try {
                inputStreamReader.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    private String fixLineFeeds(String str) {
        return str.replace(Manifest.EOL, "\n").replace("\n", System.lineSeparator());
    }

    private String patchContent(String str, String str2) {
        int iIndexOf = str.indexOf(LOAD_FRAME);
        return iIndexOf >= 0 ? str.substring(0, iIndexOf) + str2 + str.substring(iIndexOf + LOAD_FRAME_LEN) : str;
    }

    private void doModuleArguments(Commandline commandline) {
        if (!this.moduleNames.isEmpty()) {
            commandline.createArgument().setValue("--module");
            commandline.createArgument().setValue((String) this.moduleNames.stream().map(new Javadoc$$ExternalSyntheticLambda0()).collect(Collectors.joining(",")));
        }
        if (this.modulePath != null) {
            commandline.createArgument().setValue("--module-path");
            commandline.createArgument().setPath(this.modulePath);
        }
        if (this.moduleSourcePath != null) {
            commandline.createArgument().setValue("--module-source-path");
            commandline.createArgument().setPath(this.moduleSourcePath);
        }
    }

    private class JavadocOutputStream extends LogOutputStream {
        private String queuedLine;
        private boolean sawWarnings;

        JavadocOutputStream(int i) {
            super((Task) Javadoc.this, i);
            this.queuedLine = null;
            this.sawWarnings = false;
        }

        @Override // org.apache.tools.ant.taskdefs.LogOutputStream
        protected void processLine(String str, int i) {
            if (str.matches("(\\d) warning[s]?$")) {
                this.sawWarnings = true;
            }
            if (i == 2 && str.startsWith("Generating ")) {
                String str2 = this.queuedLine;
                if (str2 != null) {
                    super.processLine(str2, 3);
                }
                this.queuedLine = str;
                return;
            }
            if (this.queuedLine != null) {
                if (str.startsWith("Building ")) {
                    super.processLine(this.queuedLine, 3);
                } else {
                    super.processLine(this.queuedLine, 2);
                }
                this.queuedLine = null;
            }
            super.processLine(str, i);
        }

        protected void logFlush() {
            String str = this.queuedLine;
            if (str != null) {
                super.processLine(str, 3);
                this.queuedLine = null;
            }
        }

        public boolean sawWarnings() {
            return this.sawWarnings;
        }
    }

    protected String expand(String str) {
        return getProject().replaceProperties(str);
    }
}
