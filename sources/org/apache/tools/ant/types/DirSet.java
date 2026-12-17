package org.apache.tools.ant.types;

import java.util.Iterator;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.resources.FileResourceIterator;

/* JADX INFO: loaded from: classes2.dex */
public class DirSet extends AbstractFileSet implements ResourceCollection {
    @Override // org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        return true;
    }

    public DirSet() {
    }

    protected DirSet(DirSet dirSet) {
        super(dirSet);
    }

    @Override // org.apache.tools.ant.types.AbstractFileSet, org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        if (isReference()) {
            return getRef().clone();
        }
        return super.clone();
    }

    @Override // java.lang.Iterable
    public Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        return new FileResourceIterator(getProject(), getDir(getProject()), getDirectoryScanner().getIncludedDirectories());
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public int size() {
        if (isReference()) {
            return getRef().size();
        }
        return getDirectoryScanner().getIncludedDirsCount();
    }

    @Override // org.apache.tools.ant.types.AbstractFileSet, org.apache.tools.ant.types.DataType
    public String toString() {
        return UByte$$ExternalSyntheticBackport0.m(";", getDirectoryScanner().getIncludedDirectories());
    }

    @Override // org.apache.tools.ant.types.AbstractFileSet
    protected AbstractFileSet getRef(Project project) {
        return (AbstractFileSet) getCheckedRef(DirSet.class, getDataTypeName(), project);
    }

    private DirSet getRef() {
        return (DirSet) getCheckedRef(DirSet.class);
    }
}
