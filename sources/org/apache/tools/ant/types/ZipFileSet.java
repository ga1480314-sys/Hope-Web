package org.apache.tools.ant.types;

import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;

/* JADX INFO: loaded from: classes2.dex */
public class ZipFileSet extends ArchiveFileSet {
    public ZipFileSet() {
    }

    protected ZipFileSet(FileSet fileSet) {
        super(fileSet);
    }

    protected ZipFileSet(ZipFileSet zipFileSet) {
        super((ArchiveFileSet) zipFileSet);
    }

    @Override // org.apache.tools.ant.types.ArchiveFileSet
    protected ArchiveScanner newArchiveScanner() {
        ZipScanner zipScanner = new ZipScanner();
        zipScanner.setEncoding(getEncoding());
        return zipScanner;
    }

    @Override // org.apache.tools.ant.types.FileSet, org.apache.tools.ant.types.AbstractFileSet
    protected AbstractFileSet getRef(Project project) {
        dieOnCircularReference(project);
        Object referencedObject = getRefid().getReferencedObject(project);
        if (referencedObject instanceof ZipFileSet) {
            return (AbstractFileSet) referencedObject;
        }
        if (referencedObject instanceof FileSet) {
            ZipFileSet zipFileSet = new ZipFileSet((FileSet) referencedObject);
            configureFileSet(zipFileSet);
            return zipFileSet;
        }
        throw new BuildException(getRefid().getRefId() + " doesn't denote a zipfileset or a fileset");
    }

    @Override // org.apache.tools.ant.types.ArchiveFileSet
    protected AbstractFileSet getRef() {
        return getRef(getProject());
    }

    @Override // org.apache.tools.ant.types.ArchiveFileSet, org.apache.tools.ant.types.FileSet, org.apache.tools.ant.types.AbstractFileSet, org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        if (isReference()) {
            return getRef().clone();
        }
        return super.clone();
    }
}
