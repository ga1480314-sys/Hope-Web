package org.apache.tools.ant.taskdefs;

import java.io.File;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.launch.Locator;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.ignore.FastIgnoreRule;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class ManifestClassPath extends Task {
    private File dir;
    private int maxParentLevels = 2;
    private String name;
    private Path path;

    @Override // org.apache.tools.ant.Task
    public void execute() {
        if (this.name == null) {
            throw new BuildException("Missing 'property' attribute!");
        }
        if (this.dir == null) {
            throw new BuildException("Missing 'jarfile' attribute!");
        }
        if (getProject().getProperty(this.name) != null) {
            throw new BuildException("Property '%s' already set!", this.name);
        }
        if (this.path == null) {
            throw new BuildException("Missing nested <classpath>!");
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < this.maxParentLevels + 1; i++) {
            sb.append("../");
        }
        String string = sb.toString();
        FileUtils fileUtils = FileUtils.getFileUtils();
        this.dir = fileUtils.normalize(this.dir.getAbsolutePath());
        StringBuilder sb2 = new StringBuilder();
        for (String str : this.path.list()) {
            String absolutePath = new File(str).getAbsolutePath();
            File fileNormalize = fileUtils.normalize(absolutePath);
            try {
                String relativePath = this.dir.equals(fileNormalize) ? BranchConfig.LOCAL_REPOSITORY : FileUtils.getRelativePath(this.dir, fileNormalize);
                String canonicalPath = fileNormalize.getCanonicalPath();
                if (File.separatorChar != '/') {
                    canonicalPath = canonicalPath.replace(File.separatorChar, FastIgnoreRule.PATH_SEPARATOR);
                }
                if (relativePath.equals(canonicalPath) || relativePath.startsWith(string)) {
                    throw new BuildException("No suitable relative path from %s to %s", this.dir, absolutePath);
                }
                if (fileNormalize.isDirectory() && !relativePath.endsWith("/")) {
                    relativePath = relativePath + FastIgnoreRule.PATH_SEPARATOR;
                }
                sb2.append(Locator.encodeURI(relativePath));
                sb2.append(' ');
            } catch (Exception e) {
                throw new BuildException("error trying to get the relative path from " + this.dir + " to " + absolutePath, e);
            }
        }
        getProject().setNewProperty(this.name, sb2.toString().trim());
    }

    public void setProperty(String str) {
        this.name = str;
    }

    public void setJarFile(File file) {
        File parentFile = file.getParentFile();
        if (!parentFile.isDirectory()) {
            throw new BuildException("Jar's directory not found: %s", parentFile);
        }
        this.dir = parentFile;
    }

    public void setMaxParentLevels(int i) {
        if (i < 0) {
            throw new BuildException("maxParentLevels must not be a negative number");
        }
        this.maxParentLevels = i;
    }

    public void addClassPath(Path path) {
        this.path = path;
    }
}
