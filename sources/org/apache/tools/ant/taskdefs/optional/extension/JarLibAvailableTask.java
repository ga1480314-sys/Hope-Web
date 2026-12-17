package org.apache.tools.ant.taskdefs.optional.extension;

import java.io.File;
import java.util.List;
import java.util.Vector;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;

/* JADX INFO: loaded from: classes2.dex */
public class JarLibAvailableTask extends Task {
    private final List<ExtensionSet> extensionFileSets = new Vector();
    private File libraryFile;
    private String propertyName;
    private ExtensionAdapter requiredExtension;

    public void setProperty(String str) {
        this.propertyName = str;
    }

    public void setFile(File file) {
        this.libraryFile = file;
    }

    public void addConfiguredExtension(ExtensionAdapter extensionAdapter) {
        if (this.requiredExtension != null) {
            throw new BuildException("Can not specify extension to search for multiple times.");
        }
        this.requiredExtension = extensionAdapter;
    }

    public void addConfiguredExtensionSet(ExtensionSet extensionSet) {
        this.extensionFileSets.add(extensionSet);
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        Stream streamOf;
        validate();
        final Project project = getProject();
        if (!this.extensionFileSets.isEmpty()) {
            streamOf = this.extensionFileSets.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((ExtensionSet) obj).toExtensions(project);
                }
            }).flatMap(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return Stream.of((Object[]) obj);
                }
            });
        } else {
            streamOf = Stream.of((Object[]) Extension.getAvailable(ExtensionUtil.getManifest(this.libraryFile)));
        }
        final Extension extension = this.requiredExtension.toExtension();
        if (streamOf.anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((Extension) obj).isCompatibleWith(extension);
            }
        })) {
            project.setNewProperty(this.propertyName, "true");
        }
    }

    private void validate() throws BuildException {
        if (this.requiredExtension == null) {
            throw new BuildException("Extension element must be specified.");
        }
        File file = this.libraryFile;
        if (file == null) {
            if (this.extensionFileSets.isEmpty()) {
                throw new BuildException("File attribute not specified.");
            }
        } else {
            if (!file.exists()) {
                throw new BuildException("File '%s' does not exist.", this.libraryFile);
            }
            if (!this.libraryFile.isFile()) {
                throw new BuildException("'%s' is not a file.", this.libraryFile);
            }
        }
    }
}
