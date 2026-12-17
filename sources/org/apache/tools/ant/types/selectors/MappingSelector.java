package org.apache.tools.ant.types.selectors;

import java.io.File;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.Expand;
import org.apache.tools.ant.types.Mapper;
import org.apache.tools.ant.util.FileNameMapper;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.IdentityMapper;

/* JADX INFO: loaded from: classes2.dex */
public abstract class MappingSelector extends BaseSelector {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    protected File targetdir = null;
    protected Mapper mapperElement = null;
    protected FileNameMapper map = null;
    protected int granularity = (int) FILE_UTILS.getFileTimestampGranularity();

    protected abstract boolean selectionTest(File file, File file2);

    public void setTargetdir(File file) {
        this.targetdir = file;
    }

    public Mapper createMapper() throws BuildException {
        if (this.map != null || this.mapperElement != null) {
            throw new BuildException(Expand.ERROR_MULTIPLE_MAPPERS);
        }
        Mapper mapper = new Mapper(getProject());
        this.mapperElement = mapper;
        return mapper;
    }

    public void addConfigured(FileNameMapper fileNameMapper) {
        if (this.map != null || this.mapperElement != null) {
            throw new BuildException(Expand.ERROR_MULTIPLE_MAPPERS);
        }
        this.map = fileNameMapper;
    }

    @Override // org.apache.tools.ant.types.selectors.BaseSelector
    public void verifySettings() {
        if (this.targetdir == null) {
            setError("The targetdir attribute is required.");
        }
        if (this.map == null) {
            Mapper mapper = this.mapperElement;
            if (mapper == null) {
                this.map = new IdentityMapper();
                return;
            }
            FileNameMapper implementation = mapper.getImplementation();
            this.map = implementation;
            if (implementation == null) {
                setError("Could not set <mapper> element.");
            }
        }
    }

    @Override // org.apache.tools.ant.types.selectors.BaseSelector, org.apache.tools.ant.types.selectors.FileSelector
    public boolean isSelected(File file, String str, File file2) {
        String str2;
        validate();
        String[] strArrMapFileName = this.map.mapFileName(str);
        if (strArrMapFileName == null) {
            return false;
        }
        if (strArrMapFileName.length != 1 || (str2 = strArrMapFileName[0]) == null) {
            throw new BuildException("Invalid destination file results for " + this.targetdir.getName() + " with filename " + str);
        }
        return selectionTest(file2, FILE_UTILS.resolveFile(this.targetdir, str2));
    }

    public void setGranularity(int i) {
        this.granularity = i;
    }
}
