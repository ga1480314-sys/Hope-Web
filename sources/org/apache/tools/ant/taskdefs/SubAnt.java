package org.apache.tools.ant.taskdefs;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.Objects;
import java.util.Vector;
import java.util.function.Consumer;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Main;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.DirSet;
import org.apache.tools.ant.types.FileList;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.PropertySet;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.util.StringUtils;

/* JADX INFO: loaded from: classes2.dex */
public class SubAnt extends Task {
    private Path buildpath;
    private Ant ant = null;
    private String subTarget = null;
    private String antfile = getDefaultBuildFile();
    private File genericantfile = null;
    private boolean verbose = false;
    private boolean inheritAll = false;
    private boolean inheritRefs = false;
    private boolean failOnError = true;
    private String output = null;
    private List<Property> properties = new Vector();
    private List<Ant.Reference> references = new Vector();
    private List<PropertySet> propertySets = new Vector();
    private List<Ant.TargetElement> targets = new Vector();

    protected String getDefaultBuildFile() {
        return Main.DEFAULT_BUILD_FILENAME;
    }

    @Override // org.apache.tools.ant.Task
    public void handleOutput(String str) {
        Ant ant = this.ant;
        if (ant != null) {
            ant.handleOutput(str);
        } else {
            super.handleOutput(str);
        }
    }

    @Override // org.apache.tools.ant.Task
    public int handleInput(byte[] bArr, int i, int i2) throws IOException {
        Ant ant = this.ant;
        if (ant != null) {
            return ant.handleInput(bArr, i, i2);
        }
        return super.handleInput(bArr, i, i2);
    }

    @Override // org.apache.tools.ant.Task
    public void handleFlush(String str) {
        Ant ant = this.ant;
        if (ant != null) {
            ant.handleFlush(str);
        } else {
            super.handleFlush(str);
        }
    }

    @Override // org.apache.tools.ant.Task
    public void handleErrorOutput(String str) {
        Ant ant = this.ant;
        if (ant != null) {
            ant.handleErrorOutput(str);
        } else {
            super.handleErrorOutput(str);
        }
    }

    @Override // org.apache.tools.ant.Task
    public void handleErrorFlush(String str) {
        Ant ant = this.ant;
        if (ant != null) {
            ant.handleErrorFlush(str);
        } else {
            super.handleErrorFlush(str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:59:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:61:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:63:0x0114  */
    /* JADX WARN: Code duplicated, block: B:64:0x0118  */
    /* JADX WARN: Code duplicated, block: B:66:0x0143  */
    /* JADX WARN: Code duplicated, block: B:69:0x014c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:84:0x009e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:0x00cb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:87:0x0162 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:0x0162 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    @Override // org.apache.tools.ant.Task
    public void execute() {
        File file;
        String path;
        File file2;
        Path path2 = this.buildpath;
        if (path2 == null) {
            throw new BuildException("No buildpath specified");
        }
        String[] list = path2.list();
        if (list.length < 1) {
            log("No sub-builds to iterate on", 1);
            return;
        }
        BuildException buildException = null;
        for (String str : list) {
            try {
                file = new File(str);
                try {
                    if (file.isDirectory()) {
                        if (this.verbose) {
                            path = file.getPath();
                            try {
                                log("Entering directory: " + path + "\n", 2);
                            } catch (RuntimeException e) {
                                e = e;
                                if (!getProject().isKeepGoingMode()) {
                                    if (this.verbose && path != null) {
                                        log("Leaving directory: " + path + "\n", 2);
                                    }
                                    throw e;
                                }
                            } catch (Throwable th) {
                                e = th;
                                if (!getProject().isKeepGoingMode()) {
                                    if (this.verbose && path != null) {
                                        log("Leaving directory: " + path + "\n", 2);
                                    }
                                    throw new BuildException(e);
                                }
                            }
                        } else {
                            path = null;
                        }
                        File file3 = this.genericantfile;
                        if (file3 != null) {
                            file = file3;
                            file2 = file;
                        } else {
                            file = new File(file, this.antfile);
                            file2 = null;
                        }
                    } else {
                        file2 = null;
                        path = null;
                    }
                    execute(file, file2);
                    if (this.verbose && path != null) {
                        log("Leaving directory: " + path + "\n", 2);
                    }
                    e = null;
                } catch (RuntimeException e2) {
                    e = e2;
                    path = null;
                    if (!getProject().isKeepGoingMode()) {
                        if (this.verbose) {
                            log("Leaving directory: " + path + "\n", 2);
                        }
                        throw e;
                    }
                    if (e != null) {
                        if (e instanceof BuildException) {
                            log("File '" + file + "' failed with message '" + e.getMessage() + "'.", 0);
                            if (buildException == null) {
                                buildException = (BuildException) e;
                            }
                        } else {
                            log("Target '" + file + "' failed with message '" + e.getMessage() + "'.", 0);
                            log(StringUtils.getStackTrace(e), 0);
                            if (buildException == null) {
                                buildException = new BuildException(e);
                            }
                        }
                        if (!this.verbose) {
                        }
                    }
                } catch (Throwable th2) {
                    e = th2;
                    path = null;
                    if (!getProject().isKeepGoingMode()) {
                        if (this.verbose) {
                            log("Leaving directory: " + path + "\n", 2);
                        }
                        throw new BuildException(e);
                    }
                    if (e != null) {
                        if (e instanceof BuildException) {
                            log("File '" + file + "' failed with message '" + e.getMessage() + "'.", 0);
                            if (buildException == null) {
                                buildException = (BuildException) e;
                            }
                        } else {
                            log("Target '" + file + "' failed with message '" + e.getMessage() + "'.", 0);
                            log(StringUtils.getStackTrace(e), 0);
                            if (buildException == null) {
                                buildException = new BuildException(e);
                            }
                        }
                        if (!this.verbose) {
                        }
                    }
                }
            } catch (RuntimeException e3) {
                e = e3;
                file = null;
            } catch (Throwable th3) {
                e = th3;
                file = null;
            }
            if (e != null) {
                if (e instanceof BuildException) {
                    log("File '" + file + "' failed with message '" + e.getMessage() + "'.", 0);
                    if (buildException == null) {
                        buildException = (BuildException) e;
                    }
                } else {
                    log("Target '" + file + "' failed with message '" + e.getMessage() + "'.", 0);
                    log(StringUtils.getStackTrace(e), 0);
                    if (buildException == null) {
                        buildException = new BuildException(e);
                    }
                }
                if (!this.verbose && path != null) {
                    log("Leaving directory: " + path + "\n", 2);
                }
            }
        }
        if (buildException != null) {
            throw buildException;
        }
    }

    private void execute(File file, File file2) throws BuildException {
        if (!file.exists() || file.isDirectory() || !file.canRead()) {
            String str = "Invalid file: " + file;
            if (this.failOnError) {
                throw new BuildException(str);
            }
            log(str, 1);
            return;
        }
        this.ant = createAntTask(file2);
        String absolutePath = file.getAbsolutePath();
        this.ant.setAntfile(absolutePath);
        List<Ant.TargetElement> list = this.targets;
        final Ant ant = this.ant;
        Objects.requireNonNull(ant);
        list.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.SubAnt$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ant.addConfiguredTarget((Ant.TargetElement) obj);
            }
        });
        try {
            try {
                if (this.verbose) {
                    log("Executing: " + absolutePath, 2);
                }
                this.ant.execute();
            } catch (Throwable th) {
                this.ant = null;
                throw th;
            }
        } catch (BuildException e) {
            if (this.failOnError || isHardError(e)) {
                throw e;
            }
            log("Failure for target '" + this.subTarget + "' of: " + absolutePath + "\n" + e.getMessage(), 1);
        } catch (Throwable th2) {
            if (this.failOnError || isHardError(th2)) {
                throw new BuildException(th2);
            }
            log("Failure for target '" + this.subTarget + "' of: " + absolutePath + "\n" + th2.toString(), 1);
        }
        this.ant = null;
    }

    private boolean isHardError(Throwable th) {
        if (th instanceof BuildException) {
            return isHardError(th.getCause());
        }
        return (th instanceof OutOfMemoryError) || (th instanceof ThreadDeath);
    }

    public void setAntfile(String str) {
        this.antfile = str;
    }

    public void setGenericAntfile(File file) {
        this.genericantfile = file;
    }

    public void setFailonerror(boolean z) {
        this.failOnError = z;
    }

    public void setTarget(String str) {
        this.subTarget = str;
    }

    public void addConfiguredTarget(Ant.TargetElement targetElement) {
        if (targetElement.getName().isEmpty()) {
            throw new BuildException("target name must not be empty");
        }
        this.targets.add(targetElement);
    }

    public void setVerbose(boolean z) {
        this.verbose = z;
    }

    public void setOutput(String str) {
        this.output = str;
    }

    public void setInheritall(boolean z) {
        this.inheritAll = z;
    }

    public void setInheritrefs(boolean z) {
        this.inheritRefs = z;
    }

    public void addProperty(Property property) {
        this.properties.add(property);
    }

    public void addReference(Ant.Reference reference) {
        this.references.add(reference);
    }

    public void addPropertyset(PropertySet propertySet) {
        this.propertySets.add(propertySet);
    }

    public void addDirset(DirSet dirSet) {
        add(dirSet);
    }

    public void addFileset(FileSet fileSet) {
        add(fileSet);
    }

    public void addFilelist(FileList fileList) {
        add(fileList);
    }

    public void add(ResourceCollection resourceCollection) {
        getBuildpath().add(resourceCollection);
    }

    public void setBuildpath(Path path) {
        getBuildpath().append(path);
    }

    public Path createBuildpath() {
        return getBuildpath().createPath();
    }

    public Path.PathElement createBuildpathElement() {
        return getBuildpath().createPathElement();
    }

    private Path getBuildpath() {
        if (this.buildpath == null) {
            this.buildpath = new Path(getProject());
        }
        return this.buildpath;
    }

    public void setBuildpathRef(Reference reference) {
        createBuildpath().setRefid(reference);
    }

    private Ant createAntTask(File file) {
        final Ant ant = new Ant(this);
        ant.init();
        String str = this.subTarget;
        if (str != null && !str.isEmpty()) {
            ant.setTarget(this.subTarget);
        }
        String str2 = this.output;
        if (str2 != null) {
            ant.setOutput(str2);
        }
        if (file != null) {
            ant.setDir(file);
        } else {
            ant.setUseNativeBasedir(true);
        }
        ant.setInheritAll(this.inheritAll);
        this.properties.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.SubAnt$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                SubAnt.copyProperty(ant.createProperty(), (Property) obj);
            }
        });
        List<PropertySet> list = this.propertySets;
        Objects.requireNonNull(ant);
        list.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.SubAnt$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ant.addPropertyset((PropertySet) obj);
            }
        });
        ant.setInheritRefs(this.inheritRefs);
        List<Ant.Reference> list2 = this.references;
        Objects.requireNonNull(ant);
        list2.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.SubAnt$$ExternalSyntheticLambda3
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ant.addReference((Ant.Reference) obj);
            }
        });
        return ant;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void copyProperty(Property property, Property property2) {
        property.setName(property2.getName());
        if (property2.getValue() != null) {
            property.setValue(property2.getValue());
        }
        if (property2.getFile() != null) {
            property.setFile(property2.getFile());
        }
        if (property2.getResource() != null) {
            property.setResource(property2.getResource());
        }
        if (property2.getPrefix() != null) {
            property.setPrefix(property2.getPrefix());
        }
        if (property2.getRefid() != null) {
            property.setRefid(property2.getRefid());
        }
        if (property2.getEnvironment() != null) {
            property.setEnvironment(property2.getEnvironment());
        }
        if (property2.getClasspath() != null) {
            property.setClasspath(property2.getClasspath());
        }
    }
}
