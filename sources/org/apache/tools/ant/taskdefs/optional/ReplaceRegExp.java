package org.apache.tools.ant.taskdefs.optional;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Reader;
import java.io.Writer;
import java.nio.charset.Charset;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Iterator;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.RegularExpression;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.Substitution;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.regexp.Regexp;
import org.apache.tools.ant.util.regexp.RegexpUtil;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class ReplaceRegExp extends Task {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private Union resources;
    private boolean preserveLastModified = false;
    private String encoding = null;
    private File file = null;
    private String flags = "";
    private boolean byline = false;
    private RegularExpression regex = null;
    private Substitution subs = null;

    public void setFile(File file) {
        this.file = file;
    }

    public void setMatch(String str) {
        if (this.regex != null) {
            throw new BuildException("Only one regular expression is allowed");
        }
        RegularExpression regularExpression = new RegularExpression();
        this.regex = regularExpression;
        regularExpression.setPattern(str);
    }

    public void setReplace(String str) {
        if (this.subs != null) {
            throw new BuildException("Only one substitution expression is allowed");
        }
        Substitution substitution = new Substitution();
        this.subs = substitution;
        substitution.setExpression(str);
    }

    public void setFlags(String str) {
        this.flags = str;
    }

    @Deprecated
    public void setByLine(String str) {
        this.byline = Boolean.parseBoolean(str);
    }

    public void setByLine(boolean z) {
        this.byline = z;
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public void addFileset(FileSet fileSet) {
        addConfigured(fileSet);
    }

    public void addConfigured(ResourceCollection resourceCollection) {
        if (!resourceCollection.isFilesystemOnly()) {
            throw new BuildException("only filesystem resources are supported");
        }
        if (this.resources == null) {
            this.resources = new Union();
        }
        this.resources.add(resourceCollection);
    }

    public RegularExpression createRegexp() {
        if (this.regex != null) {
            throw new BuildException("Only one regular expression is allowed.");
        }
        RegularExpression regularExpression = new RegularExpression();
        this.regex = regularExpression;
        return regularExpression;
    }

    public Substitution createSubstitution() {
        if (this.subs != null) {
            throw new BuildException("Only one substitution expression is allowed");
        }
        Substitution substitution = new Substitution();
        this.subs = substitution;
        return substitution;
    }

    public void setPreserveLastModified(boolean z) {
        this.preserveLastModified = z;
    }

    protected String doReplace(RegularExpression regularExpression, Substitution substitution, String str, int i) {
        Regexp regexp = regularExpression.getRegexp(getProject());
        if (!regexp.matches(str, i)) {
            return str;
        }
        log("Found match; substituting", 4);
        return regexp.substitute(str, substitution.getExpression(getProject()), i);
    }

    /* JADX WARN: Type inference failed for: r10v1, types: [java.io.OutputStream, java.nio.file.OpenOption[]] */
    protected void doReplace(File file, int i) throws IOException {
        Reader reader;
        Writer outputStreamWriter;
        boolean zMultilineReplace;
        int i2;
        StringBuilder sb;
        File fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), MSVSSConstants.WRITABLE_REPLACE, ".txt", null, true, true);
        try {
            String str = this.encoding;
            Charset charsetDefaultCharset = str == null ? Charset.defaultCharset() : Charset.forName(str);
            ?? r10 = new OpenOption[0];
            InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), r10);
            try {
                try {
                    OutputStream outputStreamNewOutputStream = Files.newOutputStream(fileCreateTempFile.toPath(), new OpenOption[0]);
                    try {
                        Reader inputStreamReader = new InputStreamReader(inputStreamNewInputStream, charsetDefaultCharset);
                        try {
                            outputStreamWriter = new OutputStreamWriter(outputStreamNewOutputStream, charsetDefaultCharset);
                            try {
                                String str2 = "";
                                StringBuilder sbAppend = new StringBuilder("Replacing pattern '").append(this.regex.getPattern(getProject())).append("' with '").append(this.subs.getExpression(getProject())).append("' in '").append(file.getPath()).append("'").append(this.byline ? " by line" : "");
                                if (!this.flags.isEmpty()) {
                                    str2 = " with flags: '" + this.flags + "'";
                                }
                                log(sbAppend.append(str2).append(BranchConfig.LOCAL_REPOSITORY).toString(), 3);
                                if (this.byline) {
                                    BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
                                    try {
                                        BufferedWriter bufferedWriter = new BufferedWriter(outputStreamWriter);
                                        try {
                                            StringBuilder sb2 = new StringBuilder();
                                            boolean z = false;
                                            zMultilineReplace = false;
                                            do {
                                                i2 = bufferedReader.read();
                                                if (i2 == 13) {
                                                    if (z) {
                                                        zMultilineReplace |= replaceAndWrite(sb2.toString(), bufferedWriter, i);
                                                        bufferedWriter.write(13);
                                                        sb = new StringBuilder();
                                                        sb2 = sb;
                                                    } else {
                                                        z = true;
                                                    }
                                                } else if (i2 == 10) {
                                                    zMultilineReplace |= replaceAndWrite(sb2.toString(), bufferedWriter, i);
                                                    if (z) {
                                                        bufferedWriter.write(13);
                                                        z = false;
                                                    }
                                                    bufferedWriter.write(10);
                                                    sb = new StringBuilder();
                                                    sb2 = sb;
                                                } else {
                                                    if (z || i2 < 0) {
                                                        zMultilineReplace |= replaceAndWrite(sb2.toString(), bufferedWriter, i);
                                                        if (z) {
                                                            bufferedWriter.write(13);
                                                            z = false;
                                                        }
                                                        sb2 = new StringBuilder();
                                                    }
                                                    if (i2 >= 0) {
                                                        sb2.append((char) i2);
                                                    }
                                                }
                                            } while (i2 >= 0);
                                            inputStreamReader = bufferedReader;
                                            outputStreamWriter = bufferedWriter;
                                        } catch (Throwable th) {
                                            th = th;
                                            reader = bufferedReader;
                                            outputStreamWriter = bufferedWriter;
                                            FileUtils.close(reader);
                                            FileUtils.close(outputStreamWriter);
                                            throw th;
                                        }
                                    } catch (Throwable th2) {
                                        th = th2;
                                        reader = bufferedReader;
                                    }
                                } else {
                                    zMultilineReplace = multilineReplace(inputStreamReader, outputStreamWriter, i);
                                }
                                FileUtils.close(inputStreamReader);
                                FileUtils.close(outputStreamWriter);
                                if (outputStreamNewOutputStream != null) {
                                    outputStreamNewOutputStream.close();
                                }
                                if (inputStreamNewInputStream != null) {
                                    inputStreamNewInputStream.close();
                                }
                                if (zMultilineReplace) {
                                    log("File has changed; saving the updated file", 3);
                                    try {
                                        long jLastModified = file.lastModified();
                                        FileUtils fileUtils = FILE_UTILS;
                                        fileUtils.rename(fileCreateTempFile, file, true);
                                        if (this.preserveLastModified) {
                                            fileUtils.setFileLastModified(file, jLastModified);
                                        }
                                        fileCreateTempFile = null;
                                    } catch (IOException e) {
                                        throw new BuildException("Couldn't rename temporary file " + fileCreateTempFile, e, getLocation());
                                    }
                                } else {
                                    log("No change made", 4);
                                }
                                if (fileCreateTempFile != null) {
                                    fileCreateTempFile.delete();
                                }
                            } catch (Throwable th3) {
                                th = th3;
                                reader = inputStreamReader;
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            reader = inputStreamReader;
                            outputStreamWriter = null;
                            FileUtils.close(reader);
                            FileUtils.close(outputStreamWriter);
                            throw th;
                        }
                    } catch (Throwable th5) {
                        th = th5;
                        reader = null;
                    }
                } catch (Throwable th6) {
                    if (r10 == 0) {
                        throw th6;
                    }
                    try {
                        r10.close();
                        throw th6;
                    } catch (Throwable th7) {
                        th6.addSuppressed(th7);
                        throw th6;
                    }
                }
            } catch (Throwable th8) {
                if (inputStreamNewInputStream == null) {
                    throw th8;
                }
                try {
                    inputStreamNewInputStream.close();
                    throw th8;
                } catch (Throwable th9) {
                    th8.addSuppressed(th9);
                    throw th8;
                }
            }
        } catch (Throwable th10) {
            if (fileCreateTempFile != null) {
                fileCreateTempFile.delete();
            }
            throw th10;
        }
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.regex == null) {
            throw new BuildException("No expression to match.");
        }
        if (this.subs == null) {
            throw new BuildException("Nothing to replace expression with.");
        }
        if (this.file != null && this.resources != null) {
            throw new BuildException("You cannot supply the 'file' attribute and resource collections at the same time.");
        }
        int iAsOptions = RegexpUtil.asOptions(this.flags);
        File file = this.file;
        if (file != null && file.exists()) {
            try {
                doReplace(this.file, iAsOptions);
            } catch (IOException e) {
                log("An error occurred processing file: '" + this.file.getAbsolutePath() + "': " + e.toString(), 0);
            }
        } else if (this.file != null) {
            log("The following file is missing: '" + this.file.getAbsolutePath() + "'", 0);
        }
        Union union = this.resources;
        if (union != null) {
            Iterator<Resource> it = union.iterator();
            while (it.hasNext()) {
                File file2 = ((FileProvider) it.next().as(FileProvider.class)).getFile();
                if (file2.exists()) {
                    try {
                        doReplace(file2, iAsOptions);
                    } catch (Exception e2) {
                        log("An error occurred processing file: '" + file2.getAbsolutePath() + "': " + e2.toString(), 0);
                    }
                } else {
                    log("The following file is missing: '" + file2.getAbsolutePath() + "'", 0);
                }
            }
        }
    }

    private boolean multilineReplace(Reader reader, Writer writer, int i) throws IOException {
        return replaceAndWrite(FileUtils.safeReadFully(reader), writer, i);
    }

    private boolean replaceAndWrite(String str, Writer writer, int i) throws IOException {
        String strDoReplace = doReplace(this.regex, this.subs, str, i);
        writer.write(strDoReplace);
        return !strDoReplace.equals(str);
    }
}
