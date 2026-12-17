package org.apache.tools.ant.taskdefs;

import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.nio.charset.Charset;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Objects;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.util.StreamUtils;

/* JADX INFO: loaded from: classes2.dex */
public class ManifestTask extends Task {
    public static final String VALID_ATTRIBUTE_CHARS = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_";
    private String encoding;
    private File manifestFile;
    private Mode mode;
    private Manifest nestedManifest = new Manifest();
    private boolean mergeClassPaths = false;
    private boolean flattenClassPaths = false;

    public static class Mode extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"update", MSVSSConstants.WRITABLE_REPLACE};
        }
    }

    public ManifestTask() {
        Mode mode = new Mode();
        this.mode = mode;
        mode.setValue(MSVSSConstants.WRITABLE_REPLACE);
    }

    public void addConfiguredSection(final Manifest.Section section) throws ManifestException {
        Stream streamEnumerationAsStream = StreamUtils.enumerationAsStream(section.getAttributeKeys());
        Objects.requireNonNull(section);
        streamEnumerationAsStream.map(new Function() { // from class: org.apache.tools.ant.taskdefs.ManifestTask$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return section.getAttribute((String) obj);
            }
        }).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.ManifestTask$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.checkAttribute((Manifest.Attribute) obj);
            }
        });
        this.nestedManifest.addConfiguredSection(section);
    }

    public void addConfiguredAttribute(Manifest.Attribute attribute) throws ManifestException {
        checkAttribute(attribute);
        this.nestedManifest.addConfiguredAttribute(attribute);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkAttribute(Manifest.Attribute attribute) throws BuildException {
        String name = attribute.getName();
        char cCharAt = name.charAt(0);
        if (cCharAt == '-' || cCharAt == '_') {
            throw new BuildException("Manifest attribute names must not start with '%c'.", Character.valueOf(cCharAt));
        }
        for (int i = 0; i < name.length(); i++) {
            char cCharAt2 = name.charAt(i);
            if (VALID_ATTRIBUTE_CHARS.indexOf(cCharAt2) < 0) {
                throw new BuildException("Manifest attribute names must not contain '%c'", Character.valueOf(cCharAt2));
            }
        }
    }

    public void setFile(File file) {
        this.manifestFile = file;
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public void setMode(Mode mode) {
        this.mode = mode;
    }

    public void setMergeClassPathAttributes(boolean z) {
        this.mergeClassPaths = z;
    }

    public void setFlattenAttributes(boolean z) {
        this.flattenClassPaths = z;
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00d5 A[Catch: ManifestException -> 0x0152, TryCatch #3 {ManifestException -> 0x0152, blocks: (B:44:0x00c7, B:46:0x00d5, B:49:0x00df, B:52:0x00e8, B:53:0x00e9), top: B:83:0x00c7 }] */
    /* JADX WARN: Code duplicated, block: B:49:0x00df A[Catch: ManifestException -> 0x0152, TryCatch #3 {ManifestException -> 0x0152, blocks: (B:44:0x00c7, B:46:0x00d5, B:49:0x00df, B:52:0x00e8, B:53:0x00e9), top: B:83:0x00c7 }] */
    /* JADX WARN: Code duplicated, block: B:50:0x00e5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:51:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:52:0x00e8 A[Catch: ManifestException -> 0x0152, TryCatch #3 {ManifestException -> 0x0152, blocks: (B:44:0x00c7, B:46:0x00d5, B:49:0x00df, B:52:0x00e8, B:53:0x00e9), top: B:83:0x00c7 }] */
    /* JADX WARN: Code duplicated, block: B:56:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:61:0x0120 A[Catch: IOException -> 0x0136, TRY_ENTER, TRY_LEAVE, TryCatch #5 {IOException -> 0x0136, blocks: (B:58:0x00fd, B:61:0x0120, B:70:0x0135, B:69:0x0132, B:66:0x012d, B:59:0x0115, B:63:0x0124, B:64:0x012b), top: B:84:0x00fd, inners: #1, #8 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x0124 A[Catch: all -> 0x012c, TRY_ENTER, TryCatch #8 {all -> 0x012c, blocks: (B:59:0x0115, B:63:0x0124, B:64:0x012b), top: B:87:0x0115, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:84:0x00fd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        BuildException buildException;
        PrintWriter printWriter;
        ManifestException e;
        Manifest manifest;
        IOException e2;
        if (this.manifestFile == null) {
            throw new BuildException("the file attribute is required");
        }
        Manifest defaultManifest = Manifest.getDefaultManifest();
        Manifest manifest2 = null;
        if (this.manifestFile.exists()) {
            String str = this.encoding;
            if (str == null) {
                str = "UTF-8";
            }
            try {
                InputStreamReader inputStreamReader = new InputStreamReader(Files.newInputStream(this.manifestFile.toPath(), new OpenOption[0]), Charset.forName(str));
                try {
                    manifest = new Manifest(inputStreamReader);
                    try {
                        inputStreamReader.close();
                        buildException = null;
                    } catch (IOException e3) {
                        e2 = e3;
                        buildException = new BuildException("Failed to read " + this.manifestFile, e2, getLocation());
                    } catch (ManifestException e4) {
                        e = e4;
                        buildException = new BuildException("Existing manifest " + this.manifestFile + " is invalid", e, getLocation());
                    }
                } catch (Throwable th) {
                    try {
                        inputStreamReader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (IOException e5) {
                e2 = e5;
                manifest = null;
                buildException = new BuildException("Failed to read " + this.manifestFile, e2, getLocation());
                manifest2 = manifest;
                StreamUtils.enumerationAsStream(this.nestedManifest.getWarnings()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.ManifestTask$$ExternalSyntheticLambda0
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m2074lambda$execute$0$orgapachetoolsanttaskdefsManifestTask((String) obj);
                    }
                });
                if ("update".equals(this.mode.getValue())) {
                    if (manifest2 != null) {
                        defaultManifest.merge(manifest2, false, this.mergeClassPaths);
                    } else if (buildException != null) {
                        throw buildException;
                    }
                }
                defaultManifest.merge(this.nestedManifest, false, this.mergeClassPaths);
                if (defaultManifest.equals(manifest2)) {
                    log("Manifest has not changed, do not recreate", 3);
                    return;
                }
                try {
                    printWriter = new PrintWriter(new OutputStreamWriter(Files.newOutputStream(this.manifestFile.toPath(), new OpenOption[0]), Manifest.JAR_CHARSET));
                    try {
                        defaultManifest.write(printWriter, this.flattenClassPaths);
                        if (printWriter.checkError()) {
                            throw new IOException("Encountered an error writing manifest");
                        }
                        printWriter.close();
                        return;
                    } catch (Throwable th3) {
                        try {
                            printWriter.close();
                        } catch (Throwable th4) {
                            th3.addSuppressed(th4);
                        }
                        throw th3;
                    }
                } catch (IOException e6) {
                    throw new BuildException("Failed to write " + this.manifestFile, e6, getLocation());
                }
                throw new BuildException("Failed to write " + this.manifestFile, e6, getLocation());
            } catch (ManifestException e7) {
                e = e7;
                manifest = null;
                buildException = new BuildException("Existing manifest " + this.manifestFile + " is invalid", e, getLocation());
                manifest2 = manifest;
                StreamUtils.enumerationAsStream(this.nestedManifest.getWarnings()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.ManifestTask$$ExternalSyntheticLambda0
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m2074lambda$execute$0$orgapachetoolsanttaskdefsManifestTask((String) obj);
                    }
                });
                if ("update".equals(this.mode.getValue())) {
                    if (manifest2 != null) {
                        defaultManifest.merge(manifest2, false, this.mergeClassPaths);
                    } else if (buildException != null) {
                        throw buildException;
                    }
                }
                defaultManifest.merge(this.nestedManifest, false, this.mergeClassPaths);
                if (defaultManifest.equals(manifest2)) {
                    log("Manifest has not changed, do not recreate", 3);
                    return;
                }
                printWriter = new PrintWriter(new OutputStreamWriter(Files.newOutputStream(this.manifestFile.toPath(), new OpenOption[0]), Manifest.JAR_CHARSET));
                defaultManifest.write(printWriter, this.flattenClassPaths);
                if (printWriter.checkError()) {
                    throw new IOException("Encountered an error writing manifest");
                }
                printWriter.close();
                return;
                throw new BuildException("Failed to write " + this.manifestFile, e6, getLocation());
            }
            manifest2 = manifest;
        } else {
            File parentFile = this.manifestFile.getParentFile();
            if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs() && !parentFile.isDirectory()) {
                throw new BuildException("Failed to create missing parent directory for %s", this.manifestFile);
            }
            buildException = null;
        }
        StreamUtils.enumerationAsStream(this.nestedManifest.getWarnings()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.ManifestTask$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2074lambda$execute$0$orgapachetoolsanttaskdefsManifestTask((String) obj);
            }
        });
        try {
            if ("update".equals(this.mode.getValue()) && this.manifestFile.exists()) {
                if (manifest2 != null) {
                    defaultManifest.merge(manifest2, false, this.mergeClassPaths);
                } else if (buildException != null) {
                    throw buildException;
                }
            }
            defaultManifest.merge(this.nestedManifest, false, this.mergeClassPaths);
            if (defaultManifest.equals(manifest2)) {
                log("Manifest has not changed, do not recreate", 3);
                return;
            }
            printWriter = new PrintWriter(new OutputStreamWriter(Files.newOutputStream(this.manifestFile.toPath(), new OpenOption[0]), Manifest.JAR_CHARSET));
            defaultManifest.write(printWriter, this.flattenClassPaths);
            if (printWriter.checkError()) {
                throw new IOException("Encountered an error writing manifest");
            }
            printWriter.close();
            return;
            throw new BuildException("Failed to write " + this.manifestFile, e6, getLocation());
        } catch (ManifestException e8) {
            throw new BuildException("Manifest is invalid", e8, getLocation());
        }
    }

    /* JADX INFO: renamed from: lambda$execute$0$org-apache-tools-ant-taskdefs-ManifestTask, reason: not valid java name */
    /* synthetic */ void m2074lambda$execute$0$orgapachetoolsanttaskdefsManifestTask(String str) {
        log("Manifest warning: " + str, 1);
    }
}
