package org.apache.tools.ant.taskdefs;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Properties;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.util.FileUtils;
import org.eclipse.jgit.lib.BranchConfig;
import org.eclipse.jgit.transport.WalkEncryption;

/* JADX INFO: loaded from: classes2.dex */
public class BuildNumber extends Task {
    private static final String DEFAULT_FILENAME = "build.number";
    private static final String DEFAULT_PROPERTY_NAME = "build.number";
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private File myFile;

    public void setFile(File file) {
        this.myFile = file;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        File file = this.myFile;
        validate();
        Properties propertiesLoadProperties = loadProperties();
        int buildNumber = getBuildNumber(propertiesLoadProperties);
        propertiesLoadProperties.put("build.number", String.valueOf(buildNumber + 1));
        try {
            try {
                OutputStream outputStreamNewOutputStream = Files.newOutputStream(this.myFile.toPath(), new OpenOption[0]);
                try {
                    propertiesLoadProperties.store(outputStreamNewOutputStream, "Build Number for ANT. Do not edit!");
                    if (outputStreamNewOutputStream != null) {
                        outputStreamNewOutputStream.close();
                    }
                    this.myFile = file;
                    getProject().setNewProperty("build.number", String.valueOf(buildNumber));
                } catch (Throwable th) {
                    if (outputStreamNewOutputStream != null) {
                        try {
                            outputStreamNewOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (IOException e) {
                throw new BuildException("Error while writing " + this.myFile, e);
            }
        } catch (Throwable th3) {
            this.myFile = file;
            throw th3;
        }
    }

    private int getBuildNumber(Properties properties) throws BuildException {
        String strTrim = properties.getProperty("build.number", WalkEncryption.Vals.DEFAULT_VERS).trim();
        try {
            return Integer.parseInt(strTrim);
        } catch (NumberFormatException e) {
            throw new BuildException(this.myFile + " contains a non integer build number: " + strTrim, e);
        }
    }

    private Properties loadProperties() throws BuildException {
        try {
            InputStream inputStreamNewInputStream = Files.newInputStream(this.myFile.toPath(), new OpenOption[0]);
            try {
                Properties properties = new Properties();
                properties.load(inputStreamNewInputStream);
                if (inputStreamNewInputStream != null) {
                    inputStreamNewInputStream.close();
                }
                return properties;
            } catch (Throwable th) {
                if (inputStreamNewInputStream != null) {
                    try {
                        inputStreamNewInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException(e);
        }
    }

    private void validate() throws BuildException {
        if (this.myFile == null) {
            this.myFile = FILE_UTILS.resolveFile(getProject().getBaseDir(), "build.number");
        }
        if (!this.myFile.exists()) {
            try {
                FILE_UTILS.createNewFile(this.myFile);
            } catch (IOException e) {
                throw new BuildException(this.myFile + " doesn't exist and new file can't be created.", e);
            }
        }
        if (!this.myFile.canRead()) {
            throw new BuildException("Unable to read from " + this.myFile + BranchConfig.LOCAL_REPOSITORY);
        }
        if (!this.myFile.canWrite()) {
            throw new BuildException("Unable to write to " + this.myFile + BranchConfig.LOCAL_REPOSITORY);
        }
    }
}
