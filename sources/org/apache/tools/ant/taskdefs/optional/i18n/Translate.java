package org.apache.tools.ant.taskdefs.optional.i18n;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Vector;
import org.apache.commons.lang3.SystemProperties;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.taskdefs.MatchingTask;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.LineTokenizer;

/* JADX INFO: loaded from: classes2.dex */
public class Translate extends MatchingTask {
    private static final int BUNDLE_DEFAULT_LANGUAGE = 6;
    private static final int BUNDLE_DEFAULT_LANGUAGE_COUNTRY = 5;
    private static final int BUNDLE_DEFAULT_LANGUAGE_COUNTRY_VARIANT = 4;
    private static final int BUNDLE_MAX_ALTERNATIVES = 7;
    private static final int BUNDLE_NOMATCH = 3;
    private static final int BUNDLE_SPECIFIED_LANGUAGE = 2;
    private static final int BUNDLE_SPECIFIED_LANGUAGE_COUNTRY = 1;
    private static final int BUNDLE_SPECIFIED_LANGUAGE_COUNTRY_VARIANT = 0;
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private String bundle;
    private String bundleCountry;
    private String bundleEncoding;
    private String bundleLanguage;
    private String bundleVariant;
    private String destEncoding;
    private long destLastModified;
    private String endToken;
    private boolean forceOverwrite;
    private String srcEncoding;
    private long srcLastModified;
    private String startToken;
    private File toDir;
    private List<FileSet> filesets = new Vector();
    private Map<String, String> resourceMap = new Hashtable();
    private long[] bundleLastModified = new long[7];
    private boolean loaded = false;

    public void setBundle(String str) {
        this.bundle = str;
    }

    public void setBundleLanguage(String str) {
        this.bundleLanguage = str;
    }

    public void setBundleCountry(String str) {
        this.bundleCountry = str;
    }

    public void setBundleVariant(String str) {
        this.bundleVariant = str;
    }

    public void setToDir(File file) {
        this.toDir = file;
    }

    public void setStartToken(String str) {
        this.startToken = str;
    }

    public void setEndToken(String str) {
        this.endToken = str;
    }

    public void setSrcEncoding(String str) {
        this.srcEncoding = str;
    }

    public void setDestEncoding(String str) {
        this.destEncoding = str;
    }

    public void setBundleEncoding(String str) {
        this.bundleEncoding = str;
    }

    public void setForceOverwrite(boolean z) {
        this.forceOverwrite = z;
    }

    public void addFileset(FileSet fileSet) {
        this.filesets.add(fileSet);
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        if (this.bundle == null) {
            throw new BuildException("The bundle attribute must be set.", getLocation());
        }
        if (this.startToken == null) {
            throw new BuildException("The starttoken attribute must be set.", getLocation());
        }
        if (this.endToken == null) {
            throw new BuildException("The endtoken attribute must be set.", getLocation());
        }
        if (this.bundleLanguage == null) {
            this.bundleLanguage = Locale.getDefault().getLanguage();
        }
        if (this.bundleCountry == null) {
            this.bundleCountry = Locale.getDefault().getCountry();
        }
        if (this.bundleVariant == null) {
            this.bundleVariant = new Locale(this.bundleLanguage, this.bundleCountry).getVariant();
        }
        File file = this.toDir;
        if (file == null) {
            throw new BuildException("The todir attribute must be set.", getLocation());
        }
        if (!file.exists()) {
            this.toDir.mkdirs();
        } else if (this.toDir.isFile()) {
            throw new BuildException("%s is not a directory", this.toDir);
        }
        if (this.srcEncoding == null) {
            this.srcEncoding = System.getProperty(SystemProperties.FILE_ENCODING);
        }
        if (this.destEncoding == null) {
            this.destEncoding = this.srcEncoding;
        }
        if (this.bundleEncoding == null) {
            this.bundleEncoding = this.srcEncoding;
        }
        loadResourceMaps();
        translate();
    }

    private void loadResourceMaps() throws BuildException {
        Locale locale = new Locale(this.bundleLanguage, this.bundleCountry, this.bundleVariant);
        String str = locale.getLanguage().isEmpty() ? "" : "_" + locale.getLanguage();
        String str2 = locale.getCountry().isEmpty() ? "" : "_" + locale.getCountry();
        processBundle(this.bundle + str + str2 + (locale.getVariant().isEmpty() ? "" : "_" + locale.getVariant()), 0, false);
        processBundle(this.bundle + str + str2, 1, false);
        processBundle(this.bundle + str, 2, false);
        processBundle(this.bundle, 3, false);
        Locale locale2 = Locale.getDefault();
        String str3 = locale2.getLanguage().isEmpty() ? "" : "_" + locale2.getLanguage();
        String str4 = locale2.getCountry().isEmpty() ? "" : "_" + locale2.getCountry();
        String str5 = locale2.getVariant().isEmpty() ? "" : "_" + locale2.getVariant();
        this.bundleEncoding = System.getProperty(SystemProperties.FILE_ENCODING);
        processBundle(this.bundle + str3 + str4 + str5, 4, false);
        processBundle(this.bundle + str3 + str4, 5, false);
        processBundle(this.bundle + str3, 6, true);
    }

    private void processBundle(String str, int i, boolean z) throws BuildException {
        File fileResolveFile = getProject().resolveFile(str + ".properties");
        try {
            InputStream inputStreamNewInputStream = Files.newInputStream(fileResolveFile.toPath(), new OpenOption[0]);
            this.loaded = true;
            this.bundleLastModified[i] = fileResolveFile.lastModified();
            log("Using " + fileResolveFile, 4);
            loadResourceMap(inputStreamNewInputStream);
        } catch (IOException e) {
            log(fileResolveFile + " not found.", 4);
            if (!this.loaded && z) {
                throw new BuildException(e.getMessage(), getLocation());
            }
        }
    }

    private void loadResourceMap(InputStream inputStream) throws BuildException {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, this.bundleEncoding));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line != null) {
                        if (line.trim().length() > 1 && '#' != line.charAt(0) && '!' != line.charAt(0)) {
                            int iIndexOf = line.indexOf(61);
                            if (-1 == iIndexOf) {
                                iIndexOf = line.indexOf(58);
                            }
                            if (-1 == iIndexOf) {
                                for (int i = 0; i < line.length(); i++) {
                                    if (Character.isSpaceChar(line.charAt(i))) {
                                        iIndexOf = i;
                                        break;
                                    }
                                }
                            }
                            if (-1 != iIndexOf) {
                                String strTrim = line.substring(0, iIndexOf).trim();
                                String strTrim2 = line.substring(iIndexOf + 1).trim();
                                while (strTrim2.endsWith("\\")) {
                                    strTrim2 = strTrim2.substring(0, strTrim2.length() - 1);
                                    String line2 = bufferedReader.readLine();
                                    if (line2 == null) {
                                        break;
                                    } else {
                                        strTrim2 = strTrim2 + line2.trim();
                                    }
                                }
                                if (!strTrim.isEmpty()) {
                                    this.resourceMap.putIfAbsent(strTrim, strTrim2);
                                }
                            }
                        }
                    } else {
                        bufferedReader.close();
                        return;
                    }
                } catch (Throwable th) {
                    try {
                        bufferedReader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            }
        } catch (IOException e) {
            throw new BuildException(e.getMessage(), getLocation());
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x008a  */
    /* JADX WARN: Code duplicated, block: B:27:0x008e A[Catch: IOException -> 0x00e2, TryCatch #0 {IOException -> 0x00e2, blocks: (B:8:0x0029, B:9:0x0031, B:11:0x0040, B:15:0x005f, B:17:0x007a, B:27:0x008e, B:33:0x009e, B:35:0x00a3, B:36:0x00bf, B:14:0x0045), top: B:44:0x0029, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x0098  */
    /* JADX WARN: Code duplicated, block: B:30:0x009a  */
    /* JADX WARN: Code duplicated, block: B:33:0x009e A[Catch: IOException -> 0x00e2, LOOP:2: B:25:0x008b->B:33:0x009e, LOOP_END, TryCatch #0 {IOException -> 0x00e2, blocks: (B:8:0x0029, B:9:0x0031, B:11:0x0040, B:15:0x005f, B:17:0x007a, B:27:0x008e, B:33:0x009e, B:35:0x00a3, B:36:0x00bf, B:14:0x0045), top: B:44:0x0029, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x00a3 A[Catch: IOException -> 0x00e2, TryCatch #0 {IOException -> 0x00e2, blocks: (B:8:0x0029, B:9:0x0031, B:11:0x0040, B:15:0x005f, B:17:0x007a, B:27:0x008e, B:33:0x009e, B:35:0x00a3, B:36:0x00bf, B:14:0x0045), top: B:44:0x0029, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x00bf A[Catch: IOException -> 0x00e2, TRY_LEAVE, TryCatch #0 {IOException -> 0x00e2, blocks: (B:8:0x0029, B:9:0x0031, B:11:0x0040, B:15:0x005f, B:17:0x007a, B:27:0x008e, B:33:0x009e, B:35:0x00a3, B:36:0x00bf, B:14:0x0045), top: B:44:0x0029, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:53:0x009d A[SYNTHETIC] */
    private void translate() throws BuildException {
        DirectoryScanner directoryScanner;
        boolean z;
        int i;
        Iterator<FileSet> it = this.filesets.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            DirectoryScanner directoryScanner2 = it.next().getDirectoryScanner(getProject());
            String[] includedFiles = directoryScanner2.getIncludedFiles();
            int length = includedFiles.length;
            int i3 = i2;
            int i4 = 0;
            while (i4 < length) {
                String str = includedFiles[i4];
                try {
                    File fileResolveFile = FILE_UTILS.resolveFile(this.toDir, str);
                    try {
                        File file = new File(fileResolveFile.getParent());
                        if (!file.exists()) {
                            file.mkdirs();
                        }
                    } catch (Exception e) {
                        log("Exception occurred while trying to check/create  parent directory.  " + e.getMessage(), 4);
                    }
                    this.destLastModified = fileResolveFile.lastModified();
                    File fileResolveFile2 = FILE_UTILS.resolveFile(directoryScanner2.getBasedir(), str);
                    long jLastModified = fileResolveFile2.lastModified();
                    this.srcLastModified = jLastModified;
                    if (this.forceOverwrite) {
                        directoryScanner = directoryScanner2;
                    } else {
                        directoryScanner = directoryScanner2;
                        if (this.destLastModified >= jLastModified) {
                            z = false;
                        }
                        if (!z) {
                            for (i = 0; i < 7; i++) {
                                if (this.destLastModified < this.bundleLastModified[i]) {
                                    z = true;
                                } else {
                                    z = false;
                                }
                                if (z) {
                                    break;
                                }
                            }
                        }
                        if (z) {
                            log("Processing " + str, 4);
                            translateOneFile(fileResolveFile2, fileResolveFile);
                            i3++;
                        } else {
                            log("Skipping " + str + " as destination file is up to date", 3);
                        }
                        i4++;
                        directoryScanner2 = directoryScanner;
                    }
                    z = true;
                    if (!z) {
                        while (i < 7) {
                            if (this.destLastModified < this.bundleLastModified[i]) {
                                z = true;
                            } else {
                                z = false;
                            }
                            if (z) {
                                break;
                                break;
                            }
                        }
                    }
                    if (z) {
                        log("Processing " + str, 4);
                        translateOneFile(fileResolveFile2, fileResolveFile);
                        i3++;
                    } else {
                        log("Skipping " + str + " as destination file is up to date", 3);
                    }
                    i4++;
                    directoryScanner2 = directoryScanner;
                } catch (IOException e2) {
                    throw new BuildException(e2.getMessage(), getLocation());
                }
            }
            i2 = i3;
        }
        log("Translation performed on " + i2 + " file(s).", 4);
    }

    private void translateOneFile(File file, File file2) throws IOException {
        String str;
        int length;
        BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(Files.newOutputStream(file2.toPath(), new OpenOption[0]), this.destEncoding));
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Files.newInputStream(file.toPath(), new OpenOption[0]), this.srcEncoding));
            try {
                LineTokenizer lineTokenizer = new LineTokenizer();
                lineTokenizer.setIncludeDelims(true);
                String token = lineTokenizer.getToken(bufferedReader);
                while (token != null) {
                    int iIndexOf = token.indexOf(this.startToken);
                    while (iIndexOf >= 0 && this.startToken.length() + iIndexOf <= token.length()) {
                        int iIndexOf2 = token.indexOf(this.endToken, this.startToken.length() + iIndexOf);
                        if (iIndexOf2 < 0) {
                            length = iIndexOf + 1;
                        } else {
                            String strSubstring = token.substring(this.startToken.length() + iIndexOf, iIndexOf2);
                            boolean z = true;
                            for (int i = 0; i < strSubstring.length() && z; i++) {
                                char cCharAt = strSubstring.charAt(i);
                                if (cCharAt == ':' || cCharAt == '=' || Character.isSpaceChar(cCharAt)) {
                                    z = false;
                                }
                            }
                            if (z) {
                                if (this.resourceMap.containsKey(strSubstring)) {
                                    str = this.resourceMap.get(strSubstring);
                                } else {
                                    log("Replacement string missing for: " + strSubstring, 3);
                                    str = this.startToken + strSubstring + this.endToken;
                                }
                                token = token.substring(0, iIndexOf) + str + token.substring(iIndexOf2 + this.endToken.length());
                                length = iIndexOf + str.length();
                            } else {
                                length = iIndexOf + 1;
                            }
                        }
                        iIndexOf = token.indexOf(this.startToken, length);
                    }
                    bufferedWriter.write(token);
                    token = lineTokenizer.getToken(bufferedReader);
                }
                bufferedReader.close();
                bufferedWriter.close();
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                bufferedWriter.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }
}
