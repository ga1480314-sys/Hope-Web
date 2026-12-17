package org.apache.tools.ant.taskdefs.launcher;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class VmsCommandLauncher extends Java13CommandLauncher {
    @Override // org.apache.tools.ant.taskdefs.launcher.CommandLauncher
    public Process exec(Project project, String[] strArr, String[] strArr2) throws IOException {
        File fileCreateCommandFile = createCommandFile(project, strArr, strArr2);
        Process processExec = super.exec(project, new String[]{fileCreateCommandFile.getPath()}, strArr2);
        deleteAfter(fileCreateCommandFile, processExec);
        return processExec;
    }

    @Override // org.apache.tools.ant.taskdefs.launcher.Java13CommandLauncher, org.apache.tools.ant.taskdefs.launcher.CommandLauncher
    public Process exec(Project project, String[] strArr, String[] strArr2, File file) throws IOException {
        File fileCreateCommandFile = createCommandFile(project, strArr, strArr2);
        Process processExec = super.exec(project, new String[]{fileCreateCommandFile.getPath()}, strArr2, file);
        deleteAfter(fileCreateCommandFile, processExec);
        return processExec;
    }

    private File createCommandFile(Project project, String[] strArr, String[] strArr2) throws IOException {
        File fileCreateTempFile = FILE_UTILS.createTempFile(project, "ANT", ".COM", null, true, true);
        BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(fileCreateTempFile));
        if (strArr2 != null) {
            try {
                for (String str : strArr2) {
                    int iIndexOf = str.indexOf(61);
                    if (iIndexOf != -1) {
                        bufferedWriter.write("$ DEFINE/NOLOG ");
                        bufferedWriter.write(str.substring(0, iIndexOf));
                        bufferedWriter.write(" \"");
                        bufferedWriter.write(str.substring(iIndexOf + 1));
                        bufferedWriter.write(34);
                        bufferedWriter.newLine();
                    }
                }
            } catch (Throwable th) {
                try {
                    bufferedWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        bufferedWriter.write("$ " + strArr[0]);
        for (int i = 1; i < strArr.length; i++) {
            bufferedWriter.write(" -");
            bufferedWriter.newLine();
            bufferedWriter.write(strArr[i]);
        }
        bufferedWriter.close();
        return fileCreateTempFile;
    }

    private void deleteAfter(final File file, final Process process) {
        new Thread(new Runnable() { // from class: org.apache.tools.ant.taskdefs.launcher.VmsCommandLauncher$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                VmsCommandLauncher.lambda$deleteAfter$0(process, file);
            }
        }).start();
    }

    static /* synthetic */ void lambda$deleteAfter$0(Process process, File file) {
        try {
            process.waitFor();
        } catch (InterruptedException unused) {
        }
        FileUtils.delete(file);
    }
}
