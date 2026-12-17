package org.apache.tools.ant.taskdefs.optional;

import java.io.File;
import java.util.EnumSet;
import java.util.List;
import java.util.Vector;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.stream.Stream;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.optional.javah.JavahAdapter;
import org.apache.tools.ant.taskdefs.optional.javah.JavahAdapterFactory;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.util.facade.FacadeTaskHelper;
import org.apache.tools.ant.util.facade.ImplementationSpecificArgument;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class Javah extends Task {
    private Path bootclasspath;
    private String cls;
    private File destDir;
    private FacadeTaskHelper facade;
    private List<ClassArgument> classes = new Vector(2);
    private Path classpath = null;
    private File outputFile = null;
    private boolean verbose = false;
    private boolean force = false;
    private boolean old = false;
    private boolean stubs = false;
    private Vector<FileSet> files = new Vector<>();
    private JavahAdapter nestedAdapter = null;

    private enum Settings {
        cls,
        files,
        classes
    }

    public Javah() {
        this.facade = null;
        this.facade = new FacadeTaskHelper(JavahAdapterFactory.getDefault());
    }

    public void setClass(String str) {
        this.cls = str;
    }

    public ClassArgument createClass() {
        ClassArgument classArgument = new ClassArgument();
        this.classes.add(classArgument);
        return classArgument;
    }

    public class ClassArgument {
        private String name;

        public ClassArgument() {
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }
    }

    public void addFileSet(FileSet fileSet) {
        this.files.add(fileSet);
    }

    public String[] getClasses() {
        Stream streamConcat = Stream.concat(this.files.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.Javah$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2098lambda$getClasses$0$orgapachetoolsanttaskdefsoptionalJavah((FileSet) obj);
            }
        }).flatMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.Javah$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Stream.of((Object[]) obj);
            }
        }).map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.Javah$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((String) obj).replace('\\', ClassUtils.PACKAGE_SEPARATOR_CHAR).replace(FastIgnoreRule.PATH_SEPARATOR, ClassUtils.PACKAGE_SEPARATOR_CHAR).replaceFirst("\\.class$", "");
            }
        }), this.classes.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.Javah$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Javah.ClassArgument) obj).getName();
            }
        }));
        String str = this.cls;
        if (str != null) {
            streamConcat = Stream.concat(Stream.of((Object[]) str.split(",")).map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.Javah$$ExternalSyntheticLambda4
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((String) obj).trim();
                }
            }), streamConcat);
        }
        return (String[]) streamConcat.toArray(new IntFunction() { // from class: org.apache.tools.ant.taskdefs.optional.Javah$$ExternalSyntheticLambda5
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return Javah.lambda$getClasses$2(i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$getClasses$0$org-apache-tools-ant-taskdefs-optional-Javah, reason: not valid java name */
    /* synthetic */ String[] m2098lambda$getClasses$0$orgapachetoolsanttaskdefsoptionalJavah(FileSet fileSet) {
        return fileSet.getDirectoryScanner(getProject()).getIncludedFiles();
    }

    static /* synthetic */ String[] lambda$getClasses$2(int i) {
        return new String[i];
    }

    public void setDestdir(File file) {
        this.destDir = file;
    }

    public File getDestdir() {
        return this.destDir;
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

    public Path getClasspath() {
        return this.classpath;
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

    public Path getBootclasspath() {
        return this.bootclasspath;
    }

    public void setOutputFile(File file) {
        this.outputFile = file;
    }

    public File getOutputfile() {
        return this.outputFile;
    }

    public void setForce(boolean z) {
        this.force = z;
    }

    public boolean getForce() {
        return this.force;
    }

    public void setOld(boolean z) {
        this.old = z;
    }

    public boolean getOld() {
        return this.old;
    }

    public void setStubs(boolean z) {
        this.stubs = z;
    }

    public boolean getStubs() {
        return this.stubs;
    }

    public void setVerbose(boolean z) {
        this.verbose = z;
    }

    public boolean getVerbose() {
        return this.verbose;
    }

    public void setImplementation(String str) {
        if ("default".equals(str)) {
            this.facade.setImplementation(JavahAdapterFactory.getDefault());
        } else {
            this.facade.setImplementation(str);
        }
    }

    public ImplementationSpecificArgument createArg() {
        ImplementationSpecificArgument implementationSpecificArgument = new ImplementationSpecificArgument();
        this.facade.addImplementationArgument(implementationSpecificArgument);
        return implementationSpecificArgument;
    }

    public String[] getCurrentArgs() {
        return this.facade.getArgs();
    }

    public Path createImplementationClasspath() {
        return this.facade.getImplementationClasspath(getProject());
    }

    public void add(JavahAdapter javahAdapter) {
        if (this.nestedAdapter != null) {
            throw new BuildException("Can't have more than one javah adapter");
        }
        this.nestedAdapter = javahAdapter;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        EnumSet enumSetNoneOf = EnumSet.noneOf(Settings.class);
        if (this.cls != null) {
            enumSetNoneOf.add(Settings.cls);
        }
        if (!this.classes.isEmpty()) {
            enumSetNoneOf.add(Settings.classes);
        }
        if (!this.files.isEmpty()) {
            enumSetNoneOf.add(Settings.files);
        }
        if (enumSetNoneOf.size() > 1) {
            throw new BuildException("Exactly one of " + Settings.values() + " attributes is required", getLocation());
        }
        File file = this.destDir;
        if (file != null) {
            if (!file.isDirectory()) {
                throw new BuildException("destination directory \"" + this.destDir + "\" does not exist or is not a directory", getLocation());
            }
            if (this.outputFile != null) {
                throw new BuildException("destdir and outputFile are mutually exclusive", getLocation());
            }
        }
        Path path = this.classpath;
        if (path == null) {
            this.classpath = new Path(getProject()).concatSystemClasspath("last");
        } else {
            this.classpath = path.concatSystemClasspath("ignore");
        }
        JavahAdapter adapter = this.nestedAdapter;
        if (adapter == null) {
            adapter = JavahAdapterFactory.getAdapter(this.facade.getImplementation(), this, createImplementationClasspath());
        }
        if (!adapter.compile(this)) {
            throw new BuildException("compilation failed");
        }
    }

    public void logAndAddFiles(Commandline commandline) {
        logAndAddFilesToCompile(commandline);
    }

    protected void logAndAddFilesToCompile(Commandline commandline) {
        log("Compilation " + commandline.describeArguments(), 3);
        String[] classes = getClasses();
        StringBuilder sb = new StringBuilder("Class");
        if (classes.length > 1) {
            sb.append("es");
        }
        sb.append(String.format(" to be compiled:%n", new Object[0]));
        for (String str : classes) {
            commandline.createArgument().setValue(str);
            sb.append(String.format("    %s%n", str));
        }
        log(sb.toString(), 3);
    }
}
