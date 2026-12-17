package org.apache.tools.ant.types;

import java.util.Iterator;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.resources.FileResourceIterator;

/* JADX INFO: loaded from: classes2.dex */
public class FileSet extends AbstractFileSet implements ResourceCollection {
    public boolean isFilesystemOnly() {
        return true;
    }

    public FileSet() {
    }

    protected FileSet(FileSet fileSet) {
        super(fileSet);
    }

    @Override // org.apache.tools.ant.types.AbstractFileSet, org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        if (isReference()) {
            return getRef().clone();
        }
        return super.clone();
    }

    public Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        return new FileResourceIterator(getProject(), getDir(getProject()), getDirectoryScanner().getIncludedFiles());
    }

    public int size() {
        if (isReference()) {
            return getRef().size();
        }
        return getDirectoryScanner().getIncludedFilesCount();
    }

    @Override // org.apache.tools.ant.types.AbstractFileSet
    protected AbstractFileSet getRef(Project project) {
        return (AbstractFileSet) getCheckedRef(FileSet.class, getDataTypeName(), project);
    }

    private FileSet getRef() {
        return (FileSet) getCheckedRef(FileSet.class);
    }
}
