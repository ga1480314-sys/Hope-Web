package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class TokenizedPath {
    private final String path;
    private final String[] tokenizedPath;
    public static final TokenizedPath EMPTY_PATH = new TokenizedPath("", new String[0]);
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final boolean[] CS_SCAN_ONLY = {true};
    private static final boolean[] CS_THEN_NON_CS = {true, false};

    public TokenizedPath(String str) {
        this(str, SelectorUtils.tokenizePathAsArray(str));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0037  */
    public TokenizedPath(TokenizedPath tokenizedPath, String str) {
        if (!tokenizedPath.path.isEmpty()) {
            String str2 = tokenizedPath.path;
            if (str2.charAt(str2.length() - 1) != File.separatorChar) {
                this.path = tokenizedPath.path + File.separatorChar + str;
            } else {
                this.path = tokenizedPath.path + str;
            }
        } else {
            this.path = tokenizedPath.path + str;
        }
        String[] strArr = new String[tokenizedPath.tokenizedPath.length + 1];
        this.tokenizedPath = strArr;
        String[] strArr2 = tokenizedPath.tokenizedPath;
        System.arraycopy(strArr2, 0, strArr, 0, strArr2.length);
        strArr[tokenizedPath.tokenizedPath.length] = str;
    }

    TokenizedPath(String str, String[] strArr) {
        this.path = str;
        this.tokenizedPath = strArr;
    }

    public String toString() {
        return this.path;
    }

    public int depth() {
        return this.tokenizedPath.length;
    }

    String[] getTokens() {
        return this.tokenizedPath;
    }

    public File findFile(File file, boolean z) {
        String[] strArr = this.tokenizedPath;
        if (FileUtils.isAbsolutePath(this.path)) {
            if (file == null) {
                String[] strArrDissect = FILE_UTILS.dissect(this.path);
                File file2 = new File(strArrDissect[0]);
                strArr = SelectorUtils.tokenizePathAsArray(strArrDissect[1]);
                file = file2;
            } else {
                FileUtils fileUtils = FILE_UTILS;
                File fileNormalize = fileUtils.normalize(this.path);
                String strRemoveLeadingPath = fileUtils.removeLeadingPath(file, fileNormalize);
                if (strRemoveLeadingPath.equals(fileNormalize.getAbsolutePath())) {
                    return null;
                }
                strArr = SelectorUtils.tokenizePathAsArray(strRemoveLeadingPath);
            }
        }
        return findFile(file, strArr, z);
    }

    public boolean isSymlink(File file) {
        Path path;
        String[] strArr = this.tokenizedPath;
        int length = strArr.length;
        int i = 0;
        while (i < length) {
            String str = strArr[i];
            if (file == null) {
                path = Paths.get(str, new String[0]);
            } else {
                path = Paths.get(file.toPath().toString(), str);
            }
            if (Files.isSymbolicLink(path)) {
                return true;
            }
            i++;
            file = new File(file, str);
        }
        return false;
    }

    public boolean equals(Object obj) {
        return (obj instanceof TokenizedPath) && this.path.equals(((TokenizedPath) obj).path);
    }

    public int hashCode() {
        return this.path.hashCode();
    }

    /* JADX WARN: Code duplicated, block: B:28:0x003f  */
    private static File findFile(File file, String[] strArr, boolean z) {
        for (String str : strArr) {
            if (!file.isDirectory()) {
                return null;
            }
            String[] list = file.list();
            if (list == null) {
                throw new BuildException("IO error scanning directory %s", file.getAbsolutePath());
            }
            boolean[] zArr = z ? CS_SCAN_ONLY : CS_THEN_NON_CS;
            boolean z2 = false;
            for (int i = 0; !z2 && i < zArr.length; i++) {
                for (int i2 = 0; !z2 && i2 < list.length; i2++) {
                    if (zArr[i]) {
                        if (list[i2].equals(str)) {
                            file = new File(file, list[i2]);
                            z2 = true;
                        }
                    } else if (list[i2].equalsIgnoreCase(str)) {
                        file = new File(file, list[i2]);
                        z2 = true;
                    }
                }
            }
            if (!z2) {
                return null;
            }
        }
        if (strArr.length != 0 || file.isDirectory()) {
            return file;
        }
        return null;
    }

    public TokenizedPattern toPattern() {
        return new TokenizedPattern(this.path, this.tokenizedPath);
    }
}
