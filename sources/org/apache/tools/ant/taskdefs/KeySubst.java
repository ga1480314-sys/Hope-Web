package org.apache.tools.ant.taskdefs;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.Reader;
import java.io.Writer;
import java.util.Hashtable;
import java.util.StringTokenizer;
import org.apache.commons.text.StringSubstitutor;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.StringUtils;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
@Deprecated
public class KeySubst extends Task {
    private File source = null;
    private File dest = null;
    private String sep = Marker.ANY_MARKER;
    private Hashtable<String, String> replacements = new Hashtable<>();

    @Override // org.apache.tools.ant.Task
    public void execute() throws Throwable {
        BufferedWriter bufferedWriter;
        Throwable th;
        BufferedReader bufferedReader;
        IOException e;
        log("!! KeySubst is deprecated. Use Filter + Copy instead. !!");
        log("Performing Substitutions");
        if (this.source == null || this.dest == null) {
            log("Source and destinations must not be null");
            return;
        }
        try {
            bufferedReader = new BufferedReader(new FileReader(this.source));
            try {
                this.dest.delete();
                bufferedWriter = new BufferedWriter(new FileWriter(this.dest));
                try {
                    try {
                        for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
                            if (!line.isEmpty()) {
                                bufferedWriter.write(replace(line, this.replacements));
                            }
                            bufferedWriter.newLine();
                        }
                        bufferedWriter.flush();
                    } catch (IOException e2) {
                        e = e2;
                        log(StringUtils.getStackTrace(e), 0);
                    }
                } catch (Throwable th2) {
                    th = th2;
                    FileUtils.close((Writer) bufferedWriter);
                    FileUtils.close((Reader) bufferedReader);
                    throw th;
                }
            } catch (IOException e3) {
                bufferedWriter = null;
                e = e3;
            } catch (Throwable th3) {
                bufferedWriter = null;
                th = th3;
                FileUtils.close((Writer) bufferedWriter);
                FileUtils.close((Reader) bufferedReader);
                throw th;
            }
        } catch (IOException e4) {
            bufferedWriter = null;
            e = e4;
            bufferedReader = null;
        } catch (Throwable th4) {
            bufferedWriter = null;
            th = th4;
            bufferedReader = null;
        }
        FileUtils.close((Writer) bufferedWriter);
        FileUtils.close((Reader) bufferedReader);
    }

    public void setSrc(File file) {
        this.source = file;
    }

    public void setDest(File file) {
        this.dest = file;
    }

    public void setSep(String str) {
        this.sep = str;
    }

    public void setKeys(String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str, this.sep, false);
        while (stringTokenizer.hasMoreTokens()) {
            StringTokenizer stringTokenizer2 = new StringTokenizer(stringTokenizer.nextToken().trim(), "=", false);
            this.replacements.put(stringTokenizer2.nextToken(), stringTokenizer2.nextToken());
        }
    }

    public static void main(String[] strArr) {
        try {
            Hashtable hashtable = new Hashtable();
            hashtable.put("VERSION", "1.0.3");
            hashtable.put("b", "ffff");
            System.out.println(replace("$f ${VERSION} f ${b} jj $", hashtable));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static String replace(String str, Hashtable<String, String> hashtable) throws BuildException {
        StringBuilder sb = new StringBuilder();
        int length = 0;
        while (true) {
            int iIndexOf = str.indexOf(StringSubstitutor.DEFAULT_VAR_START, length);
            if (iIndexOf > -1) {
                int i = iIndexOf + 3;
                String strSubstring = str.substring(iIndexOf + 2, str.indexOf(StringSubstitutor.DEFAULT_VAR_END, i));
                sb.append((CharSequence) str, length, iIndexOf);
                if (hashtable.containsKey(strSubstring)) {
                    sb.append(hashtable.get(strSubstring));
                } else {
                    sb.append(StringSubstitutor.DEFAULT_VAR_START);
                    sb.append(strSubstring);
                    sb.append(StringSubstitutor.DEFAULT_VAR_END);
                }
                length = strSubstring.length() + i;
            } else {
                sb.append(str.substring(length));
                return sb.toString();
            }
        }
    }
}
