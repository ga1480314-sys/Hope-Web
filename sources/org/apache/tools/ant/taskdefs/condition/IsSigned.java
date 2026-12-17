package org.apache.tools.ant.taskdefs.condition;

import java.io.File;
import java.io.IOException;
import java.util.function.Predicate;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.ManifestTask;
import org.apache.tools.ant.types.DataType;
import org.apache.tools.ant.util.StreamUtils;
import org.apache.tools.zip.ZipEntry;
import org.apache.tools.zip.ZipFile;

/* JADX INFO: loaded from: classes2.dex */
public class IsSigned extends DataType implements Condition {
    private static final int SHORT_SIG_LIMIT = 8;
    private static final String SIG_END = ".SF";
    private static final String SIG_START = "META-INF/";
    private File file;
    private String name;

    public void setFile(File file) {
        this.file = file;
    }

    public void setName(String str) {
        this.name = str;
    }

    public static boolean isSigned(File file, String str) throws IOException {
        ZipFile zipFile = new ZipFile(file);
        try {
            if (str == null) {
                boolean zAnyMatch = StreamUtils.enumerationAsStream(zipFile.getEntries()).anyMatch(new Predicate() { // from class: org.apache.tools.ant.taskdefs.condition.IsSigned$$ExternalSyntheticLambda0
                    @Override // java.util.function.Predicate
                    public final boolean test(Object obj) {
                        return IsSigned.lambda$isSigned$0((ZipEntry) obj);
                    }
                });
                zipFile.close();
                return zAnyMatch;
            }
            String strReplaceInvalidChars = replaceInvalidChars(str);
            boolean z = true;
            boolean z2 = zipFile.getEntry(new StringBuilder(SIG_START).append(strReplaceInvalidChars.toUpperCase()).append(SIG_END).toString()) != null;
            boolean z3 = strReplaceInvalidChars.length() > 8 && zipFile.getEntry(new StringBuilder(SIG_START).append(strReplaceInvalidChars.substring(0, 8).toUpperCase()).append(SIG_END).toString()) != null;
            if (!z2 && !z3) {
                z = false;
            }
            zipFile.close();
            return z;
        } catch (Throwable th) {
            try {
                zipFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static /* synthetic */ boolean lambda$isSigned$0(ZipEntry zipEntry) {
        return zipEntry.getName().startsWith(SIG_START) && zipEntry.getName().endsWith(SIG_END);
    }

    @Override // org.apache.tools.ant.taskdefs.condition.Condition
    public boolean eval() {
        File file = this.file;
        if (file == null) {
            throw new BuildException("The file attribute must be set.");
        }
        boolean zIsSigned = false;
        if (!file.exists()) {
            log("The file \"" + this.file.getAbsolutePath() + "\" does not exist.", 3);
            return false;
        }
        try {
            zIsSigned = isSigned(this.file, this.name);
        } catch (IOException e) {
            log("Got IOException reading file \"" + this.file.getAbsolutePath() + "\"" + e, 1);
        }
        if (zIsSigned) {
            log("File \"" + this.file.getAbsolutePath() + "\" is signed.", 3);
        }
        return zIsSigned;
    }

    private static String replaceInvalidChars(String str) {
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        for (char c : str.toCharArray()) {
            if (ManifestTask.VALID_ATTRIBUTE_CHARS.indexOf(c) < 0) {
                sb.append("_");
                z = true;
            } else {
                sb.append(c);
            }
        }
        return z ? sb.toString() : str;
    }
}
