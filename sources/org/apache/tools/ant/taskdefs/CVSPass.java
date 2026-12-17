package org.apache.tools.ant.taskdefs;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.Reader;
import java.io.Writer;
import kotlin.text.Typography;
import org.apache.commons.codec.language.Soundex;
import org.apache.commons.lang3.CharUtils;
import org.apache.commons.lang3.ClassUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.util.FileUtils;
import org.bouncycastle.pqc.math.linearalgebra.Matrix;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class CVSPass extends Task {
    private File passFile;
    private String cvsRoot = null;
    private String password = null;
    private final char[] shifts = {0, 1, 2, 3, 4, 5, 6, 7, '\b', '\t', '\n', 11, '\f', CharUtils.CR, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 'r', 'x', '5', 'O', '`', 'm', 'H', 'l', 'F', '@', Matrix.MATRIX_TYPE_RANDOM_LT, 'C', 't', 'J', 'D', 'W', 'o', '4', 'K', 'w', '1', Typography.quote, Matrix.MATRIX_TYPE_RANDOM_REGULAR, 'Q', '_', 'A', 'p', 'V', 'v', 'n', 'z', 'i', ')', '9', 'S', '+', ClassUtils.PACKAGE_SEPARATOR_CHAR, 'f', '(', 'Y', Typography.amp, 'g', Soundex.SILENT_MARKER, '2', '*', '{', '[', '#', '}', '7', '6', 'B', '|', '~', ';', FastIgnoreRule.PATH_SEPARATOR, '\\', 'G', 's', 'N', 'X', 'k', 'j', '8', '$', 'y', 'u', 'h', 'e', 'd', 'E', 'I', 'c', '?', '^', ']', '\'', '%', '=', '0', ':', 'q', ' ', Matrix.MATRIX_TYPE_ZERO, ',', 'b', Typography.less, '3', '!', 'a', Typography.greater, 'M', 'T', 'P', Matrix.MATRIX_TYPE_RANDOM_UT, 223, 225, 216, 187, 166, 229, Typography.half, 222, 188, 141, 249, 148, 200, 184, 136, 248, 190, 199, 170, 181, 204, 138, 232, 218, Typography.middleDot, 255, 234, 220, 247, 213, 203, 226, 193, Typography.registered, 172, 228, 252, 217, 201, 131, 230, 197, 211, 145, 238, 161, 179, Typography.nbsp, 212, 207, 221, 254, 173, 202, 146, 224, 151, 140, 196, 205, 130, 135, 133, 143, 246, 192, 159, 244, 239, 185, 168, Typography.times, 144, 139, 165, 180, 157, 147, 186, 214, Typography.degree, 227, 231, 219, Typography.copyright, 175, 156, 206, 198, 129, 164, 150, 210, 154, Typography.plusMinus, 134, 127, Typography.paragraph, 128, 158, 208, Typography.cent, 132, Typography.section, 209, 149, 241, 153, 251, 237, 236, 171, 195, 243, 233, 253, 240, 194, 250, 191, 155, 142, 137, 245, 235, Typography.pound, 242, 178, 152};

    public CVSPass() {
        this.passFile = null;
        this.passFile = new File(System.getProperty("cygwin.user.home", System.getProperty("user.home")) + File.separatorChar + ".cvspass");
    }

    @Override // org.apache.tools.ant.Task
    public final void execute() throws Throwable {
        Throwable th;
        BufferedWriter bufferedWriter;
        IOException iOException;
        BufferedReader bufferedReader;
        if (this.cvsRoot == null) {
            throw new BuildException("cvsroot is required");
        }
        if (this.password == null) {
            throw new BuildException("password is required");
        }
        log("cvsRoot: " + this.cvsRoot, 4);
        log("password: " + this.password, 4);
        log("passFile: " + this.passFile, 4);
        BufferedReader bufferedReader2 = null;
        try {
            StringBuilder sb = new StringBuilder();
            if (this.passFile.exists()) {
                bufferedReader = new BufferedReader(new FileReader(this.passFile));
                while (true) {
                    try {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        } else if (!line.startsWith(this.cvsRoot)) {
                            sb.append(line).append(System.lineSeparator());
                        }
                    } catch (IOException e) {
                        iOException = e;
                        bufferedWriter = null;
                        bufferedReader2 = bufferedReader;
                        try {
                            throw new BuildException(iOException);
                        } catch (Throwable th2) {
                            th = th2;
                            FileUtils.close((Reader) bufferedReader2);
                            FileUtils.close((Writer) bufferedWriter);
                            throw th;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        bufferedWriter = null;
                        bufferedReader2 = bufferedReader;
                        FileUtils.close((Reader) bufferedReader2);
                        FileUtils.close((Writer) bufferedWriter);
                        throw th;
                    }
                }
            } else {
                bufferedReader = null;
            }
            String str = sb.toString() + this.cvsRoot + " A" + mangle(this.password);
            log("Writing -> " + str, 4);
            bufferedWriter = new BufferedWriter(new FileWriter(this.passFile));
            try {
                bufferedWriter.write(str);
                bufferedWriter.newLine();
                FileUtils.close((Reader) bufferedReader);
                FileUtils.close((Writer) bufferedWriter);
            } catch (IOException e2) {
                iOException = e2;
                bufferedReader2 = bufferedReader;
                throw new BuildException(iOException);
            } catch (Throwable th4) {
                th = th4;
                bufferedReader2 = bufferedReader;
                FileUtils.close((Reader) bufferedReader2);
                FileUtils.close((Writer) bufferedWriter);
                throw th;
            }
        } catch (IOException e3) {
            iOException = e3;
            bufferedWriter = null;
        } catch (Throwable th5) {
            th = th5;
            bufferedWriter = null;
        }
    }

    private final String mangle(String str) {
        StringBuilder sb = new StringBuilder();
        for (char c : str.toCharArray()) {
            sb.append(this.shifts[c]);
        }
        return sb.toString();
    }

    public void setCvsroot(String str) {
        this.cvsRoot = str;
    }

    public void setPassfile(File file) {
        this.passFile = file;
    }

    public void setPassword(String str) {
        this.password = str;
    }
}
