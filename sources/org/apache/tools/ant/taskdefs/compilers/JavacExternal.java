package org.apache.tools.ant.taskdefs.compilers;

import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.JavaEnvUtils;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
public class JavacExternal extends DefaultCompilerAdapter {
    private static List<String> ARGS_FOLLOWED_BY_PATH = Arrays.asList("-cp", "-classpath", "--class-path", "-endorseddirs", "-extdirs", "--module-path", "-p", "--module-source-path", "--processor-module-path", "--processor-path", "-processorpath", "-sourcepath", "--source-path", "-bootclasspath", "--boot-class-path", "--upgrade-module-path");

    @Override // org.apache.tools.ant.taskdefs.compilers.CompilerAdapter
    public boolean execute() throws BuildException {
        this.attributes.log("Using external javac compiler", 3);
        Commandline commandline = new Commandline();
        commandline.setExecutable(getJavac().getJavacExecutable());
        if (assumeJava1_3Plus()) {
            setupModernJavacCommandlineSwitches(commandline);
        } else {
            setupJavacCommandlineSwitches(commandline, true);
        }
        int size = assumeJava1_2Plus() ? commandline.size() : -1;
        logAndAddFilesToCompile(commandline);
        if (Os.isFamily(Os.FAMILY_VMS)) {
            return execOnVMS(commandline, size);
        }
        String[] commandline2 = commandline.getCommandline();
        return executeExternalCompile(commandline2, assumeJava1_2Plus() ? moveArgFileEligibleOptionsToEnd(commandline2) : -1, true) == 0;
    }

    private int moveArgFileEligibleOptionsToEnd(String[] strArr) {
        int iNumberOfArgsNotEligibleForFile;
        int i = 1;
        while (i < strArr.length && (iNumberOfArgsNotEligibleForFile = numberOfArgsNotEligibleForFile(strArr, i)) > 0) {
            i += iNumberOfArgsNotEligibleForFile;
        }
        int i2 = i + 1;
        while (i2 < strArr.length) {
            int iNumberOfArgsNotEligibleForFile2 = numberOfArgsNotEligibleForFile(strArr, i2);
            if (iNumberOfArgsNotEligibleForFile2 > 0) {
                String[] strArr2 = (String[]) Arrays.copyOfRange(strArr, i2, i2 + iNumberOfArgsNotEligibleForFile2);
                int i3 = i2 - i;
                if (i3 >= 0) {
                    System.arraycopy(strArr, i, strArr, i + iNumberOfArgsNotEligibleForFile2, i3);
                }
                System.arraycopy(strArr2, 0, strArr, i, iNumberOfArgsNotEligibleForFile2);
                i += iNumberOfArgsNotEligibleForFile2;
                i2 += iNumberOfArgsNotEligibleForFile2 - 1;
            }
            i2++;
        }
        return i;
    }

    private static int numberOfArgsNotEligibleForFile(String[] strArr, int i) {
        String str = strArr[i];
        if (!isArgFileEligible(str)) {
            return 1;
        }
        int i2 = i + 1;
        return (i2 < strArr.length && isArgFollowedByPath(str) && containsWildcards(strArr[i2])) ? 2 : 0;
    }

    private static boolean containsWildcards(String str) {
        return str.contains(Marker.ANY_MARKER) || str.contains("?");
    }

    private static boolean isArgFileEligible(String str) {
        return (str.startsWith("-J") || str.startsWith("@") || (str.startsWith("-Xbootclasspath/") && containsWildcards(str))) ? false : true;
    }

    private static boolean isArgFollowedByPath(String str) {
        return ARGS_FOLLOWED_BY_PATH.contains(str);
    }

    private boolean execOnVMS(Commandline commandline, int i) {
        File fileCreateVmsJavaOptionFile = null;
        try {
            try {
                fileCreateVmsJavaOptionFile = JavaEnvUtils.createVmsJavaOptionFile(commandline.getArguments());
                boolean z = executeExternalCompile(new String[]{commandline.getExecutable(), MSVSSConstants.FLAG_VERSION, fileCreateVmsJavaOptionFile.getPath()}, i, true) == 0;
                FileUtils.delete(fileCreateVmsJavaOptionFile);
                return z;
            } catch (IOException unused) {
                throw new BuildException("Failed to create a temporary file for \"-V\" switch");
            }
        } catch (Throwable th) {
            FileUtils.delete(fileCreateVmsJavaOptionFile);
            throw th;
        }
    }
}
