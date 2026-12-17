package org.apache.tools.ant.types.resources;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.OpenOption;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceFactory;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class FileResource extends Resource implements Touchable, FileProvider, ResourceFactory, Appendable {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final int NULL_FILE = Resource.getMagicNumber("null file".getBytes());
    private File baseDir;
    private File file;

    public FileResource() {
    }

    public FileResource(File file, String str) {
        this.baseDir = file;
        this.file = FILE_UTILS.resolveFile(file, str);
    }

    public FileResource(File file) {
        setFile(file);
    }

    public FileResource(Project project, File file) {
        this(file);
        setProject(project);
    }

    public FileResource(Project project, String str) {
        this(project, project.resolveFile(str));
    }

    public void setFile(File file) {
        checkAttributesAllowed();
        this.file = file;
        if (file != null) {
            if (getBaseDir() == null || !FILE_UTILS.isLeadingPath(getBaseDir(), file)) {
                setBaseDir(file.getParentFile());
            }
        }
    }

    @Override // org.apache.tools.ant.types.resources.FileProvider
    public File getFile() {
        if (isReference()) {
            return getRef().getFile();
        }
        dieOnCircularReference();
        synchronized (this) {
            if (this.file == null) {
                File baseDir = getBaseDir();
                String name = super.getName();
                if (name != null) {
                    setFile(FILE_UTILS.resolveFile(baseDir, name));
                }
            }
        }
        return this.file;
    }

    public void setBaseDir(File file) {
        checkAttributesAllowed();
        this.baseDir = file;
    }

    public File getBaseDir() {
        if (isReference()) {
            return getRef().getBaseDir();
        }
        dieOnCircularReference();
        return this.baseDir;
    }

    @Override // org.apache.tools.ant.types.Resource, org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) {
        if (this.file != null || this.baseDir != null) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    @Override // org.apache.tools.ant.types.Resource
    public String getName() {
        if (isReference()) {
            return getRef().getName();
        }
        File baseDir = getBaseDir();
        if (baseDir == null) {
            return getNotNullFile().getName();
        }
        return FILE_UTILS.removeLeadingPath(baseDir, getNotNullFile());
    }

    @Override // org.apache.tools.ant.types.Resource
    public boolean isExists() {
        return isReference() ? getRef().isExists() : getNotNullFile().exists();
    }

    @Override // org.apache.tools.ant.types.Resource
    public long getLastModified() {
        if (isReference()) {
            return getRef().getLastModified();
        }
        return getNotNullFile().lastModified();
    }

    @Override // org.apache.tools.ant.types.Resource
    public boolean isDirectory() {
        return isReference() ? getRef().isDirectory() : getNotNullFile().isDirectory();
    }

    @Override // org.apache.tools.ant.types.Resource
    public long getSize() {
        return isReference() ? getRef().getSize() : getNotNullFile().length();
    }

    @Override // org.apache.tools.ant.types.Resource
    public InputStream getInputStream() throws IOException {
        return isReference() ? getRef().getInputStream() : java.nio.file.Files.newInputStream(getNotNullFile().toPath(), new OpenOption[0]);
    }

    @Override // org.apache.tools.ant.types.Resource
    public OutputStream getOutputStream() throws IOException {
        if (isReference()) {
            return getRef().getOutputStream();
        }
        return getOutputStream(false);
    }

    @Override // org.apache.tools.ant.types.resources.Appendable
    public OutputStream getAppendOutputStream() throws IOException {
        if (isReference()) {
            return getRef().getAppendOutputStream();
        }
        return getOutputStream(true);
    }

    private OutputStream getOutputStream(boolean z) throws IOException {
        File notNullFile = getNotNullFile();
        if (notNullFile.exists()) {
            if (java.nio.file.Files.isSymbolicLink(notNullFile.toPath()) && notNullFile.isFile() && !z) {
                notNullFile.delete();
            }
        } else {
            File parentFile = notNullFile.getParentFile();
            if (parentFile != null && !parentFile.exists()) {
                parentFile.mkdirs();
            }
        }
        return FileUtils.newOutputStream(notNullFile.toPath(), z);
    }

    @Override // org.apache.tools.ant.types.Resource, java.lang.Comparable
    public int compareTo(Resource resource) {
        if (isReference()) {
            return getRef().compareTo(resource);
        }
        if (equals(resource)) {
            return 0;
        }
        FileProvider fileProvider = (FileProvider) resource.as(FileProvider.class);
        if (fileProvider != null) {
            File file = getFile();
            if (file == null) {
                return -1;
            }
            File file2 = fileProvider.getFile();
            if (file2 == null) {
                return 1;
            }
            int iCompareTo = file.compareTo(file2);
            return iCompareTo != 0 ? iCompareTo : getName().compareTo(resource.getName());
        }
        return super.compareTo(resource);
    }

    @Override // org.apache.tools.ant.types.Resource
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (isReference()) {
            return getRef().equals(obj);
        }
        if (obj == null || !obj.getClass().equals(getClass())) {
            return false;
        }
        FileResource fileResource = (FileResource) obj;
        if (getFile() == null) {
            if (fileResource.getFile() == null) {
                return true;
            }
        } else if (getFile().equals(fileResource.getFile()) && getName().equals(fileResource.getName())) {
            return true;
        }
        return false;
    }

    @Override // org.apache.tools.ant.types.Resource
    public int hashCode() {
        if (isReference()) {
            return getRef().hashCode();
        }
        return MAGIC * (getFile() == null ? NULL_FILE : getFile().hashCode());
    }

    @Override // org.apache.tools.ant.types.Resource, org.apache.tools.ant.types.DataType
    public String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        File file = this.file;
        if (file == null) {
            return "(unbound file resource)";
        }
        return FILE_UTILS.normalize(file.getAbsolutePath()).getAbsolutePath();
    }

    @Override // org.apache.tools.ant.types.Resource, org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        if (isReference()) {
            return getRef().isFilesystemOnly();
        }
        dieOnCircularReference();
        return true;
    }

    @Override // org.apache.tools.ant.types.resources.Touchable
    public void touch(long j) {
        if (isReference()) {
            getRef().touch(j);
        } else {
            if (getNotNullFile().setLastModified(j)) {
                return;
            }
            log("Failed to change file modification time", 1);
        }
    }

    protected File getNotNullFile() {
        if (getFile() == null) {
            throw new BuildException("file attribute is null!");
        }
        dieOnCircularReference();
        return getFile();
    }

    @Override // org.apache.tools.ant.types.ResourceFactory
    public Resource getResource(String str) {
        FileUtils fileUtils = FILE_UTILS;
        File fileResolveFile = fileUtils.resolveFile(getFile(), str);
        FileResource fileResource = new FileResource(fileResolveFile);
        if (fileUtils.isLeadingPath(getBaseDir(), fileResolveFile)) {
            fileResource.setBaseDir(getBaseDir());
        }
        return fileResource;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.apache.tools.ant.types.Resource
    public FileResource getRef() {
        return (FileResource) getCheckedRef(FileResource.class);
    }
}
