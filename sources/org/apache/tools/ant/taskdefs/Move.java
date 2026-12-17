package org.apache.tools.ant.taskdefs;

import com.umeng.analytics.pro.bh;
import java.io.File;
import java.io.IOException;
import java.util.Map;
import java.util.Objects;
import java.util.Vector;
import java.util.function.Consumer;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.FilterSet;
import org.apache.tools.ant.types.FilterSetCollection;

/* JADX INFO: loaded from: classes2.dex */
public class Move extends Copy {
    private boolean performGc = Os.isFamily(Os.FAMILY_WINDOWS);

    public Move() {
        setOverwrite(true);
    }

    public void setPerformGcOnFailedDelete(boolean z) {
        this.performGc = z;
    }

    @Override // org.apache.tools.ant.taskdefs.Copy
    protected void validateAttributes() throws BuildException {
        if (this.file != null && this.file.isDirectory()) {
            if ((this.destFile != null && this.destDir != null) || (this.destFile == null && this.destDir == null)) {
                throw new BuildException("One and only one of tofile and todir must be set.");
            }
            this.destFile = this.destFile == null ? new File(this.destDir, this.file.getName()) : this.destFile;
            this.destDir = this.destDir == null ? this.destFile.getParentFile() : this.destDir;
            this.completeDirMap.put(this.file, this.destFile);
            this.file = null;
            return;
        }
        super.validateAttributes();
    }

    @Override // org.apache.tools.ant.taskdefs.Copy
    protected void doFileOperations() {
        if (this.completeDirMap.size() > 0) {
            for (Map.Entry<File, File> entry : this.completeDirMap.entrySet()) {
                File key = entry.getKey();
                File value = entry.getValue();
                try {
                    log("Attempting to rename dir: " + key + " to " + value, this.verbosity);
                    if (!renameFile(key, value, this.filtering, this.forceOverwrite)) {
                        FileSet fileSet = new FileSet();
                        fileSet.setProject(getProject());
                        fileSet.setDir(key);
                        addFileset(fileSet);
                        DirectoryScanner directoryScanner = fileSet.getDirectoryScanner(getProject());
                        scan(key, value, directoryScanner.getIncludedFiles(), directoryScanner.getIncludedDirectories());
                    }
                } catch (IOException e) {
                    throw new BuildException("Failed to rename dir " + key + " to " + value + " due to " + e.getMessage(), e, getLocation());
                }
            }
        }
        int size = this.fileCopyMap.size();
        if (size > 0) {
            log("Moving " + size + " file" + (size == 1 ? "" : bh.aE) + " to " + this.destDir.getAbsolutePath());
            for (Map.Entry<String, String[]> entry2 : this.fileCopyMap.entrySet()) {
                String key2 = entry2.getKey();
                File file = new File(key2);
                if (file.exists()) {
                    String[] value2 = entry2.getValue();
                    boolean z = false;
                    for (int i = 0; i < value2.length; i++) {
                        String str = value2[i];
                        if (key2.equals(str)) {
                            log("Skipping self-move of " + key2, this.verbosity);
                            z = true;
                        } else {
                            File file2 = new File(str);
                            if (i + 1 == value2.length && !z) {
                                moveFile(file, file2, this.filtering, this.forceOverwrite);
                            } else {
                                copyFile(file, file2, this.filtering, this.forceOverwrite);
                            }
                        }
                    }
                }
            }
        }
        if (this.includeEmpty) {
            int i2 = 0;
            for (Map.Entry<String, String[]> entry3 : this.dirCopyMap.entrySet()) {
                String key3 = entry3.getKey();
                boolean z2 = false;
                for (String str2 : entry3.getValue()) {
                    if (key3.equals(str2)) {
                        log("Skipping self-move of " + key3, this.verbosity);
                        z2 = true;
                    } else {
                        File file3 = new File(str2);
                        if (!file3.exists()) {
                            if (file3.mkdirs() || file3.exists()) {
                                i2++;
                            } else {
                                log("Unable to create directory " + file3.getAbsolutePath(), 0);
                            }
                        }
                    }
                }
                File file4 = new File(key3);
                if (!z2 && okToDelete(file4)) {
                    deleteDir(file4);
                }
            }
            if (i2 > 0) {
                log("Moved " + this.dirCopyMap.size() + " empty director" + (this.dirCopyMap.size() == 1 ? "y" : "ies") + " to " + i2 + " empty director" + (i2 != 1 ? "ies" : "y") + " under " + this.destDir.getAbsolutePath());
            }
        }
    }

    private void moveFile(File file, File file2, boolean z, boolean z2) {
        try {
            log("Attempting to rename: " + file + " to " + file2, this.verbosity);
            if (renameFile(file, file2, z, this.forceOverwrite)) {
                return;
            }
            copyFile(file, file2, z, z2);
            if (!getFileUtils().tryHardToDelete(file, this.performGc)) {
                throw new BuildException("Unable to delete file %s", file.getAbsolutePath());
            }
        } catch (IOException e) {
            throw new BuildException("Failed to rename " + file + " to " + file2 + " due to " + e.getMessage(), e, getLocation());
        }
    }

    private void copyFile(File file, File file2, boolean z, boolean z2) {
        try {
            log("Copying " + file + " to " + file2, this.verbosity);
            final FilterSetCollection filterSetCollection = new FilterSetCollection();
            if (z) {
                filterSetCollection.addFilterSet(getProject().getGlobalFilterSet());
            }
            Vector<FilterSet> filterSets = getFilterSets();
            Objects.requireNonNull(filterSetCollection);
            filterSets.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Move$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    filterSetCollection.addFilterSet((FilterSet) obj);
                }
            });
            try {
                getFileUtils().copyFile(file, file2, filterSetCollection, getFilterChains(), this.forceOverwrite, getPreserveLastModified(), false, getEncoding(), getOutputEncoding(), getProject(), getForce());
            } catch (IOException e) {
                e = e;
                throw new BuildException("Failed to copy " + file + " to " + file2 + " due to " + e.getMessage(), e, getLocation());
            }
        } catch (IOException e2) {
            e = e2;
        }
    }

    protected boolean okToDelete(File file) {
        String[] list = file.list();
        if (list == null) {
            return false;
        }
        for (String str : list) {
            File file2 = new File(file, str);
            if (!file2.isDirectory() || !okToDelete(file2)) {
                return false;
            }
        }
        return true;
    }

    protected void deleteDir(File file) {
        deleteDir(file, false);
    }

    protected void deleteDir(File file, boolean z) {
        String[] list = file.list();
        if (list == null) {
            return;
        }
        for (String str : list) {
            File file2 = new File(file, str);
            if (file2.isDirectory()) {
                deleteDir(file2);
            } else {
                if (z && !getFileUtils().tryHardToDelete(file2, this.performGc)) {
                    throw new BuildException("Unable to delete file %s", file2.getAbsolutePath());
                }
                throw new BuildException("UNEXPECTED ERROR - The file %s should not exist!", file2.getAbsolutePath());
            }
        }
        log("Deleting directory " + file.getAbsolutePath(), this.verbosity);
        if (!getFileUtils().tryHardToDelete(file, this.performGc)) {
            throw new BuildException("Unable to delete directory %s", file.getAbsolutePath());
        }
    }

    protected boolean renameFile(File file, File file2, boolean z, boolean z2) throws IOException, BuildException {
        if (file2.isDirectory() || z || !getFilterSets().isEmpty() || !getFilterChains().isEmpty()) {
            return false;
        }
        if (file2.isFile() && !file2.canWrite()) {
            if (!getForce()) {
                throw new IOException(String.format("can't replace read-only destination file %s", file2));
            }
            if (!getFileUtils().tryHardToDelete(file2)) {
                throw new IOException(String.format("failed to delete read-only destination file %s", file2));
            }
        }
        File parentFile = file2.getParentFile();
        if (parentFile != null && !parentFile.exists()) {
            parentFile.mkdirs();
        } else if (file2.isFile()) {
            file = getFileUtils().normalize(file.getAbsolutePath()).getCanonicalFile();
            file2 = getFileUtils().normalize(file2.getAbsolutePath());
            if (file2.getAbsolutePath().equals(file.getAbsolutePath())) {
                log("Rename of " + file + " to " + file2 + " is a no-op.", 3);
                return true;
            }
            if (!getFileUtils().areSame(file, file2) && !getFileUtils().tryHardToDelete(file2, this.performGc)) {
                throw new BuildException("Unable to remove existing file %s", file2);
            }
        }
        return file.renameTo(file2);
    }
}
