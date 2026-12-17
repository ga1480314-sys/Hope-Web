package org.apache.tools.ant.taskdefs.optional.extension;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Stack;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Reference;

/* JADX INFO: loaded from: classes2.dex */
public class ExtensionSet extends DataType {
    private final List<ExtensionAdapter> extensions = new ArrayList();
    private final List<FileSet> extensionsFilesets = new ArrayList();

    public void addExtension(ExtensionAdapter extensionAdapter) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        setChecked(false);
        this.extensions.add(extensionAdapter);
    }

    public void addLibfileset(LibFileSet libFileSet) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        setChecked(false);
        this.extensionsFilesets.add(libFileSet);
    }

    public void addFileset(FileSet fileSet) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        setChecked(false);
        this.extensionsFilesets.add(fileSet);
    }

    public Extension[] toExtensions(Project project) throws BuildException {
        if (isReference()) {
            return getRef().toExtensions(project);
        }
        dieOnCircularReference();
        ArrayList<Extension> extensions = ExtensionUtil.toExtensions(this.extensions);
        ExtensionUtil.extractExtensions(project, extensions, this.extensionsFilesets);
        return (Extension[]) extensions.toArray(new Extension[0]);
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) throws BuildException {
        if (!this.extensions.isEmpty() || !this.extensionsFilesets.isEmpty()) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    @Override // org.apache.tools.ant.types.DataType
    protected synchronized void dieOnCircularReference(Stack<Object> stack, Project project) throws BuildException {
        if (isChecked()) {
            return;
        }
        if (isReference()) {
            super.dieOnCircularReference(stack, project);
        } else {
            Iterator<ExtensionAdapter> it = this.extensions.iterator();
            while (it.hasNext()) {
                pushAndInvokeCircularReferenceCheck(it.next(), stack, project);
            }
            Iterator<FileSet> it2 = this.extensionsFilesets.iterator();
            while (it2.hasNext()) {
                pushAndInvokeCircularReferenceCheck(it2.next(), stack, project);
            }
            setChecked(true);
        }
    }

    private ExtensionSet getRef() {
        return (ExtensionSet) getCheckedRef(ExtensionSet.class);
    }

    @Override // org.apache.tools.ant.types.DataType
    public String toString() {
        return "ExtensionSet" + Arrays.asList(toExtensions(getProject()));
    }
}
