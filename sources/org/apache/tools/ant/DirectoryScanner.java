package org.apache.tools.ant;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.Vector;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceFactory;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.selectors.FileSelector;
import org.apache.tools.ant.types.selectors.SelectorScanner;
import org.apache.tools.ant.types.selectors.SelectorUtils;
import org.apache.tools.ant.types.selectors.TokenizedPath;
import org.apache.tools.ant.types.selectors.TokenizedPattern;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.VectorSet;
import org.eclipse.jgit.ignore.FastIgnoreRule;

/* JADX INFO: loaded from: classes2.dex */
public class DirectoryScanner implements FileScanner, SelectorScanner, ResourceFactory {
    public static final String DOES_NOT_EXIST_POSTFIX = " does not exist.";
    public static final int MAX_LEVELS_OF_SYMLINKS = 5;
    protected File basedir;
    protected Vector<String> dirsDeselected;
    protected Vector<String> dirsExcluded;
    protected Vector<String> dirsIncluded;
    protected Vector<String> dirsNotIncluded;
    private TokenizedPattern[] excludePatterns;
    protected String[] excludes;
    protected Vector<String> filesDeselected;
    protected Vector<String> filesExcluded;
    protected Vector<String> filesIncluded;
    protected Vector<String> filesNotIncluded;
    private TokenizedPattern[] includePatterns;
    protected String[] includes;
    private static final boolean ON_VMS = Os.isFamily(Os.FAMILY_VMS);

    @Deprecated
    protected static final String[] DEFAULTEXCLUDES = {"**/*~", "**/#*#", "**/.#*", "**/%*%", "**/._*", "**/CVS", "**/CVS/**", "**/.cvsignore", "**/SCCS", "**/SCCS/**", "**/vssver.scc", "**/.svn", "**/.svn/**", "**/.git", "**/.git/**", "**/.gitattributes", "**/.gitignore", "**/.gitmodules", "**/.hg", "**/.hg/**", "**/.hgignore", "**/.hgsub", "**/.hgsubstate", "**/.hgtags", "**/.bzr", "**/.bzr/**", "**/.bzrignore", "**/.DS_Store"};
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final Set<String> defaultExcludes = new HashSet();
    protected FileSelector[] selectors = null;
    protected boolean haveSlowResults = false;
    protected boolean isCaseSensitive = true;
    protected boolean errorOnMissingDir = true;
    private boolean followSymlinks = true;
    protected boolean everythingIncluded = true;
    private final Set<String> scannedDirs = new HashSet();
    private final Map<String, TokenizedPath> includeNonPatterns = new HashMap();
    private final Map<String, TokenizedPath> excludeNonPatterns = new HashMap();
    private boolean areNonPatternSetsReady = false;
    private boolean scanning = false;
    private final Object scanLock = new Object();
    private boolean slowScanning = false;
    private final Object slowScanLock = new Object();
    private IllegalStateException illegal = null;
    private int maxLevelsOfSymlinks = 5;
    private final Set<String> notFollowedSymlinks = new HashSet();

    static {
        resetDefaultExcludes();
    }

    protected static boolean matchPatternStart(String str, String str2) {
        return SelectorUtils.matchPatternStart(str, str2);
    }

    protected static boolean matchPatternStart(String str, String str2, boolean z) {
        return SelectorUtils.matchPatternStart(str, str2, z);
    }

    protected static boolean matchPath(String str, String str2) {
        return SelectorUtils.matchPath(str, str2);
    }

    protected static boolean matchPath(String str, String str2, boolean z) {
        return SelectorUtils.matchPath(str, str2, z);
    }

    public static boolean match(String str, String str2) {
        return SelectorUtils.match(str, str2);
    }

    protected static boolean match(String str, String str2, boolean z) {
        return SelectorUtils.match(str, str2, z);
    }

    public static String[] getDefaultExcludes() {
        String[] strArr;
        Set<String> set = defaultExcludes;
        synchronized (set) {
            strArr = (String[]) set.toArray(new String[0]);
        }
        return strArr;
    }

    public static boolean addDefaultExclude(String str) {
        boolean zAdd;
        Set<String> set = defaultExcludes;
        synchronized (set) {
            zAdd = set.add(str);
        }
        return zAdd;
    }

    public static boolean removeDefaultExclude(String str) {
        boolean zRemove;
        Set<String> set = defaultExcludes;
        synchronized (set) {
            zRemove = set.remove(str);
        }
        return zRemove;
    }

    public static void resetDefaultExcludes() {
        Set<String> set = defaultExcludes;
        synchronized (set) {
            set.clear();
            Collections.addAll(set, DEFAULTEXCLUDES);
        }
    }

    @Override // org.apache.tools.ant.FileScanner
    public void setBasedir(String str) {
        setBasedir(str == null ? null : new File(str.replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar).replace('\\', File.separatorChar)));
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized void setBasedir(File file) {
        this.basedir = file;
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized File getBasedir() {
        return this.basedir;
    }

    public synchronized boolean isCaseSensitive() {
        return this.isCaseSensitive;
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized void setCaseSensitive(boolean z) {
        this.isCaseSensitive = z;
    }

    public void setErrorOnMissingDir(boolean z) {
        this.errorOnMissingDir = z;
    }

    public synchronized boolean isFollowSymlinks() {
        return this.followSymlinks;
    }

    public synchronized void setFollowSymlinks(boolean z) {
        this.followSymlinks = z;
    }

    public void setMaxLevelsOfSymlinks(int i) {
        this.maxLevelsOfSymlinks = i;
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized void setIncludes(String[] strArr) {
        try {
            if (strArr == null) {
                this.includes = null;
            } else {
                this.includes = (String[]) Stream.of((Object[]) strArr).map(new DirectoryScanner$$ExternalSyntheticLambda0()).toArray(new IntFunction() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda14
                    @Override // java.util.function.IntFunction
                    public final Object apply(int i) {
                        return DirectoryScanner.lambda$setIncludes$0(i);
                    }
                });
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    static /* synthetic */ String[] lambda$setIncludes$0(int i) {
        return new String[i];
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized void setExcludes(String[] strArr) {
        try {
            if (strArr == null) {
                this.excludes = null;
            } else {
                this.excludes = (String[]) Stream.of((Object[]) strArr).map(new DirectoryScanner$$ExternalSyntheticLambda0()).toArray(new IntFunction() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda2
                    @Override // java.util.function.IntFunction
                    public final Object apply(int i) {
                        return DirectoryScanner.lambda$setExcludes$1(i);
                    }
                });
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    static /* synthetic */ String[] lambda$setExcludes$1(int i) {
        return new String[i];
    }

    public synchronized void addExcludes(String[] strArr) {
        if (strArr != null) {
            if (strArr.length > 0) {
                String[] strArr2 = this.excludes;
                if (strArr2 == null || strArr2.length == 0) {
                    setExcludes(strArr);
                } else {
                    this.excludes = (String[]) Stream.concat(Stream.of((Object[]) strArr2), Stream.of((Object[]) strArr).map(new DirectoryScanner$$ExternalSyntheticLambda0())).toArray(new IntFunction() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda6
                        @Override // java.util.function.IntFunction
                        public final Object apply(int i) {
                            return DirectoryScanner.lambda$addExcludes$2(i);
                        }
                    });
                }
            }
        }
    }

    static /* synthetic */ String[] lambda$addExcludes$2(int i) {
        return new String[i];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String normalizePattern(String str) {
        String strReplace = str.replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar).replace('\\', File.separatorChar);
        return strReplace.endsWith(File.separator) ? strReplace + SelectorUtils.DEEP_TREE_MATCH : strReplace;
    }

    @Override // org.apache.tools.ant.types.selectors.SelectorScanner
    public synchronized void setSelectors(FileSelector[] fileSelectorArr) {
        this.selectors = fileSelectorArr;
    }

    public synchronized boolean isEverythingIncluded() {
        return this.everythingIncluded;
    }

    @Override // org.apache.tools.ant.FileScanner
    public void scan() throws IllegalStateException {
        synchronized (this.scanLock) {
            if (this.scanning) {
                while (this.scanning) {
                    try {
                        this.scanLock.wait();
                    } catch (InterruptedException unused) {
                    }
                }
                IllegalStateException illegalStateException = this.illegal;
                if (illegalStateException != null) {
                    throw illegalStateException;
                }
                return;
            }
            boolean z = true;
            this.scanning = true;
            File file = this.basedir;
            try {
                synchronized (this) {
                    String[] strArr = null;
                    this.illegal = null;
                    clearResults();
                    String[] strArr2 = this.includes;
                    boolean z2 = strArr2 == null;
                    if (z2) {
                        strArr2 = new String[]{SelectorUtils.DEEP_TREE_MATCH};
                    }
                    this.includes = strArr2;
                    String[] strArr3 = this.excludes;
                    if (strArr3 != null) {
                        z = false;
                    }
                    if (z) {
                        strArr3 = new String[0];
                    }
                    this.excludes = strArr3;
                    File file2 = this.basedir;
                    if (file2 != null && !this.followSymlinks && Files.isSymbolicLink(file2.toPath())) {
                        this.notFollowedSymlinks.add(this.basedir.getAbsolutePath());
                        this.basedir = null;
                    }
                    File file3 = this.basedir;
                    if (file3 != null) {
                        if (file3.exists()) {
                            if (!this.basedir.isDirectory()) {
                                this.illegal = new IllegalStateException("basedir " + this.basedir + " is not a directory.");
                            }
                        } else {
                            if (!this.errorOnMissingDir) {
                                this.basedir = file;
                                synchronized (this.scanLock) {
                                    this.scanning = false;
                                    this.scanLock.notifyAll();
                                }
                                return;
                            }
                            this.illegal = new IllegalStateException("basedir " + this.basedir + DOES_NOT_EXIST_POSTFIX);
                        }
                        IllegalStateException illegalStateException2 = this.illegal;
                        if (illegalStateException2 != null) {
                            throw illegalStateException2;
                        }
                    } else if (z2) {
                        this.basedir = file;
                        synchronized (this.scanLock) {
                            this.scanning = false;
                            this.scanLock.notifyAll();
                        }
                        return;
                    }
                    if (!isIncluded(TokenizedPath.EMPTY_PATH)) {
                        this.dirsNotIncluded.addElement("");
                    } else if (isExcluded(TokenizedPath.EMPTY_PATH)) {
                        this.dirsExcluded.addElement("");
                    } else if (isSelected("", this.basedir)) {
                        this.dirsIncluded.addElement("");
                    } else {
                        this.dirsDeselected.addElement("");
                    }
                    checkIncludePatterns();
                    clearCaches();
                    this.includes = z2 ? null : this.includes;
                    if (!z) {
                        strArr = this.excludes;
                    }
                    this.excludes = strArr;
                    this.basedir = file;
                    synchronized (this.scanLock) {
                        this.scanning = false;
                        this.scanLock.notifyAll();
                    }
                }
            } catch (Throwable th) {
                this.basedir = file;
                synchronized (this.scanLock) {
                    this.scanning = false;
                    this.scanLock.notifyAll();
                    throw th;
                }
            }
        }
    }

    private void checkIncludePatterns() {
        File canonicalFile;
        String strRemoveLeadingPath;
        File file;
        File fileFindFile;
        String strRemoveLeadingPath2;
        boolean zEqualsIgnoreCase;
        File file2;
        ensureNonPatternSetsReady();
        HashMap map = new HashMap();
        for (TokenizedPattern tokenizedPattern : this.includePatterns) {
            String string = tokenizedPattern.toString();
            if (!shouldSkipPattern(string)) {
                map.put(tokenizedPattern.rtrimWildcardTokens(), string);
            }
        }
        for (Map.Entry<String, TokenizedPath> entry : this.includeNonPatterns.entrySet()) {
            String key = entry.getKey();
            if (!shouldSkipPattern(key)) {
                map.put(entry.getValue(), key);
            }
        }
        if (map.containsKey(TokenizedPath.EMPTY_PATH) && (file2 = this.basedir) != null) {
            scandir(file2, "", true);
            return;
        }
        File file3 = this.basedir;
        if (file3 != null) {
            try {
                canonicalFile = file3.getCanonicalFile();
            } catch (IOException e) {
                throw new BuildException(e);
            }
        } else {
            canonicalFile = null;
        }
        for (Map.Entry entry2 : map.entrySet()) {
            TokenizedPath tokenizedPath = (TokenizedPath) entry2.getKey();
            String string2 = tokenizedPath.toString();
            if (this.basedir != null || FileUtils.isAbsolutePath(string2)) {
                File file4 = new File(this.basedir, string2);
                if (file4.exists()) {
                    try {
                        if (this.basedir == null) {
                            strRemoveLeadingPath = file4.getCanonicalPath();
                        } else {
                            strRemoveLeadingPath = FILE_UTILS.removeLeadingPath(canonicalFile, file4.getCanonicalFile());
                        }
                        if ((!strRemoveLeadingPath.equals(string2) || ON_VMS) && (file4 = tokenizedPath.findFile(this.basedir, true)) != null && (file = this.basedir) != null) {
                            string2 = FILE_UTILS.removeLeadingPath(file, file4);
                            if (!tokenizedPath.toString().equals(string2)) {
                                tokenizedPath = new TokenizedPath(string2);
                            }
                        }
                    } catch (IOException e2) {
                        throw new BuildException(e2);
                    }
                }
                if ((file4 == null || !file4.exists()) && !isCaseSensitive() && (fileFindFile = tokenizedPath.findFile(this.basedir, false)) != null && fileFindFile.exists()) {
                    File file5 = this.basedir;
                    if (file5 == null) {
                        strRemoveLeadingPath2 = fileFindFile.getAbsolutePath();
                    } else {
                        strRemoveLeadingPath2 = FILE_UTILS.removeLeadingPath(file5, fileFindFile);
                    }
                    string2 = strRemoveLeadingPath2;
                    tokenizedPath = new TokenizedPath(string2);
                    file4 = fileFindFile;
                }
                if (file4 != null && file4.exists()) {
                    if (!this.followSymlinks && tokenizedPath.isSymlink(this.basedir)) {
                        accountForNotFollowedSymlink(tokenizedPath, file4);
                    } else if (file4.isDirectory()) {
                        if (isIncluded(tokenizedPath) && !string2.isEmpty()) {
                            accountForIncludedDir(tokenizedPath, file4, true);
                        } else {
                            scandir(file4, tokenizedPath, true);
                        }
                    } else if (file4.isFile()) {
                        String str = (String) entry2.getValue();
                        if (isCaseSensitive()) {
                            zEqualsIgnoreCase = str.equals(string2);
                        } else {
                            zEqualsIgnoreCase = str.equalsIgnoreCase(string2);
                        }
                        if (zEqualsIgnoreCase) {
                            accountForIncludedFile(tokenizedPath, file4);
                        }
                    }
                }
            }
        }
    }

    private boolean shouldSkipPattern(String str) {
        if (!FileUtils.isAbsolutePath(str)) {
            return this.basedir == null;
        }
        File file = this.basedir;
        return (file == null || SelectorUtils.matchPatternStart(str, file.getAbsolutePath(), isCaseSensitive())) ? false : true;
    }

    protected synchronized void clearResults() {
        this.filesIncluded = new VectorSet();
        this.filesNotIncluded = new VectorSet();
        this.filesExcluded = new VectorSet();
        this.filesDeselected = new VectorSet();
        this.dirsIncluded = new VectorSet();
        this.dirsNotIncluded = new VectorSet();
        this.dirsExcluded = new VectorSet();
        this.dirsDeselected = new VectorSet();
        this.everythingIncluded = this.basedir != null;
        this.scannedDirs.clear();
        this.notFollowedSymlinks.clear();
    }

    protected void slowScan() {
        synchronized (this.slowScanLock) {
            if (this.haveSlowResults) {
                return;
            }
            if (this.slowScanning) {
                while (this.slowScanning) {
                    try {
                        this.slowScanLock.wait();
                    } catch (InterruptedException unused) {
                    }
                }
                return;
            }
            this.slowScanning = true;
            try {
                synchronized (this) {
                    String[] strArr = this.includes;
                    boolean z = strArr == null;
                    if (z) {
                        strArr = new String[]{SelectorUtils.DEEP_TREE_MATCH};
                    }
                    this.includes = strArr;
                    String[] strArr2 = this.excludes;
                    boolean z2 = strArr2 == null;
                    if (z2) {
                        strArr2 = new String[0];
                    }
                    this.excludes = strArr2;
                    String[] strArr3 = new String[this.dirsExcluded.size()];
                    this.dirsExcluded.copyInto(strArr3);
                    String[] strArr4 = new String[this.dirsNotIncluded.size()];
                    this.dirsNotIncluded.copyInto(strArr4);
                    ensureNonPatternSetsReady();
                    processSlowScan(strArr3);
                    processSlowScan(strArr4);
                    clearCaches();
                    String[] strArr5 = null;
                    this.includes = z ? null : this.includes;
                    if (!z2) {
                        strArr5 = this.excludes;
                    }
                    this.excludes = strArr5;
                }
                synchronized (this.slowScanLock) {
                    this.haveSlowResults = true;
                    this.slowScanning = false;
                    this.slowScanLock.notifyAll();
                }
            } catch (Throwable th) {
                synchronized (this.slowScanLock) {
                    this.haveSlowResults = true;
                    this.slowScanning = false;
                    this.slowScanLock.notifyAll();
                    throw th;
                }
            }
        }
    }

    private void processSlowScan(String[] strArr) {
        for (String str : strArr) {
            TokenizedPath tokenizedPath = new TokenizedPath(str);
            if (!scanDuringFastScan(tokenizedPath)) {
                scandir(new File(this.basedir, str), tokenizedPath, false);
            }
        }
    }

    private boolean scanDuringFastScan(TokenizedPath tokenizedPath) {
        return couldHoldIncluded(tokenizedPath) && !contentsExcluded(tokenizedPath);
    }

    protected void scandir(File file, String str, boolean z) {
        scandir(file, new TokenizedPath(str), z);
    }

    private void scandir(File file, TokenizedPath tokenizedPath, boolean z) {
        if (file == null) {
            throw new BuildException("dir must not be null.");
        }
        String[] list = file.list();
        if (list == null) {
            if (!file.exists()) {
                throw new BuildException(file + DOES_NOT_EXIST_POSTFIX);
            }
            if (!file.isDirectory()) {
                throw new BuildException("%s is not a directory.", file);
            }
            throw new BuildException("IO error scanning directory '%s'", file.getAbsolutePath());
        }
        scandir(file, tokenizedPath, z, list, new LinkedList());
    }

    private void scandir(File file, TokenizedPath tokenizedPath, boolean z, String[] strArr, Deque<String> deque) {
        String[] strArr2;
        File file2;
        Path path;
        String[] strArr3 = strArr;
        String string = tokenizedPath.toString();
        if (!string.isEmpty() && !string.endsWith(File.separator)) {
            string = string + File.separator;
        }
        String str = string;
        if (z && hasBeenScanned(str)) {
            return;
        }
        if (!this.followSymlinks) {
            ArrayList arrayList = new ArrayList();
            for (String str2 : strArr3) {
                if (file == null) {
                    path = Paths.get(str2, new String[0]);
                } else {
                    path = Paths.get(file.toPath().toString(), str2);
                }
                if (Files.isSymbolicLink(path)) {
                    String str3 = str + str2;
                    File file3 = new File(file, str2);
                    if (file3.isDirectory()) {
                        this.dirsExcluded.addElement(str3);
                    } else if (file3.isFile()) {
                        this.filesExcluded.addElement(str3);
                    }
                    accountForNotFollowedSymlink(str3, file3);
                } else {
                    arrayList.add(str2);
                }
            }
            strArr3 = (String[]) arrayList.toArray(new String[0]);
        } else {
            deque.addFirst(file.getName());
        }
        for (String str4 : strArr3) {
            String str5 = str + str4;
            TokenizedPath tokenizedPath2 = new TokenizedPath(tokenizedPath, str4);
            File file4 = new File(file, str4);
            String[] list = (z && file4.isDirectory() && !scanDuringFastScan(tokenizedPath2)) ? new String[0] : file4.list();
            if (list == null || (list.length == 0 && file4.isFile())) {
                if (isIncluded(tokenizedPath2)) {
                    accountForIncludedFile(tokenizedPath2, file4);
                } else {
                    this.everythingIncluded = false;
                    this.filesNotIncluded.addElement(str5);
                }
            } else if (file4.isDirectory()) {
                if (this.followSymlinks && causesIllegalSymlinkLoop(str4, file, deque)) {
                    System.err.println("skipping symbolic link " + file4.getAbsolutePath() + " -- too many levels of symbolic links.");
                    this.notFollowedSymlinks.add(file4.getAbsolutePath());
                } else {
                    if (isIncluded(tokenizedPath2)) {
                        strArr2 = list;
                        file2 = file4;
                        accountForIncludedDir(tokenizedPath2, file4, z, list, deque);
                    } else {
                        strArr2 = list;
                        file2 = file4;
                        this.everythingIncluded = false;
                        this.dirsNotIncluded.addElement(str5);
                        if (z && scanDuringFastScan(tokenizedPath2)) {
                            scandir(file2, tokenizedPath2, z, strArr2, deque);
                        }
                    }
                    if (!z) {
                        scandir(file2, tokenizedPath2, z, strArr2, deque);
                    }
                }
            }
        }
        if (this.followSymlinks) {
            deque.removeFirst();
        }
    }

    private void accountForIncludedFile(TokenizedPath tokenizedPath, File file) {
        processIncluded(tokenizedPath, file, this.filesIncluded, this.filesExcluded, this.filesDeselected);
    }

    private void accountForIncludedDir(TokenizedPath tokenizedPath, File file, boolean z) {
        processIncluded(tokenizedPath, file, this.dirsIncluded, this.dirsExcluded, this.dirsDeselected);
        if (z && scanDuringFastScan(tokenizedPath)) {
            scandir(file, tokenizedPath, z);
        }
    }

    private void accountForIncludedDir(TokenizedPath tokenizedPath, File file, boolean z, String[] strArr, Deque<String> deque) {
        processIncluded(tokenizedPath, file, this.dirsIncluded, this.dirsExcluded, this.dirsDeselected);
        if (z && scanDuringFastScan(tokenizedPath)) {
            scandir(file, tokenizedPath, z, strArr, deque);
        }
    }

    private void accountForNotFollowedSymlink(String str, File file) {
        accountForNotFollowedSymlink(new TokenizedPath(str), file);
    }

    private void accountForNotFollowedSymlink(TokenizedPath tokenizedPath, File file) {
        if (isExcluded(tokenizedPath)) {
            return;
        }
        if (isIncluded(tokenizedPath) || (file.isDirectory() && scanDuringFastScan(tokenizedPath))) {
            this.notFollowedSymlinks.add(file.getAbsolutePath());
        }
    }

    private void processIncluded(TokenizedPath tokenizedPath, File file, List<String> list, List<String> list2, List<String> list3) {
        boolean z;
        String string = tokenizedPath.toString();
        if (list.contains(string) || list2.contains(string) || list3.contains(string)) {
            return;
        }
        if (isExcluded(tokenizedPath)) {
            list2.add(string);
        } else {
            if (isSelected(string, file)) {
                list.add(string);
                z = true;
            } else {
                list3.add(string);
            }
            this.everythingIncluded = z & this.everythingIncluded;
        }
        z = false;
        this.everythingIncluded = z & this.everythingIncluded;
    }

    protected boolean isIncluded(String str) {
        return isIncluded(new TokenizedPath(str));
    }

    private boolean isIncluded(final TokenizedPath tokenizedPath) {
        ensureNonPatternSetsReady();
        String string = tokenizedPath.toString();
        if (!isCaseSensitive()) {
            string = string.toUpperCase();
        }
        return this.includeNonPatterns.containsKey(string) || Stream.of((Object[]) this.includePatterns).anyMatch(new Predicate() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m2042lambda$isIncluded$3$orgapachetoolsantDirectoryScanner(tokenizedPath, (TokenizedPattern) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$isIncluded$3$org-apache-tools-ant-DirectoryScanner, reason: not valid java name */
    /* synthetic */ boolean m2042lambda$isIncluded$3$orgapachetoolsantDirectoryScanner(TokenizedPath tokenizedPath, TokenizedPattern tokenizedPattern) {
        return tokenizedPattern.matchPath(tokenizedPath, isCaseSensitive());
    }

    protected boolean couldHoldIncluded(String str) {
        return couldHoldIncluded(new TokenizedPath(str));
    }

    private boolean couldHoldIncluded(final TokenizedPath tokenizedPath) {
        return Stream.concat(Stream.of((Object[]) this.includePatterns), this.includeNonPatterns.values().stream().map(new Function() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda12
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((TokenizedPath) obj).toPattern();
            }
        })).anyMatch(new Predicate() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda13
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m2040lambda$couldHoldIncluded$4$orgapachetoolsantDirectoryScanner(tokenizedPath, (TokenizedPattern) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: couldHoldIncluded, reason: merged with bridge method [inline-methods] */
    public boolean m2040lambda$couldHoldIncluded$4$orgapachetoolsantDirectoryScanner(TokenizedPath tokenizedPath, TokenizedPattern tokenizedPattern) {
        return tokenizedPattern.matchStartOf(tokenizedPath, isCaseSensitive()) && isMorePowerfulThanExcludes(tokenizedPath.toString()) && isDeeper(tokenizedPattern, tokenizedPath);
    }

    private boolean isDeeper(TokenizedPattern tokenizedPattern, TokenizedPath tokenizedPath) {
        return tokenizedPattern.containsPattern(SelectorUtils.DEEP_TREE_MATCH) || tokenizedPattern.depth() > tokenizedPath.depth();
    }

    private boolean isMorePowerfulThanExcludes(String str) {
        return Stream.of((Object[]) this.excludePatterns).map(new Function() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((TokenizedPattern) obj).toString();
            }
        }).noneMatch(Predicate.isEqual(str + File.separatorChar + SelectorUtils.DEEP_TREE_MATCH));
    }

    boolean contentsExcluded(final TokenizedPath tokenizedPath) {
        return Stream.of((Object[]) this.excludePatterns).filter(new Predicate() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda9
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((TokenizedPattern) obj).endsWith(SelectorUtils.DEEP_TREE_MATCH);
            }
        }).map(new Function() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda10
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((TokenizedPattern) obj).withoutLastToken();
            }
        }).anyMatch(new Predicate() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda11
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m2039lambda$contentsExcluded$6$orgapachetoolsantDirectoryScanner(tokenizedPath, (TokenizedPattern) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$contentsExcluded$6$org-apache-tools-ant-DirectoryScanner, reason: not valid java name */
    /* synthetic */ boolean m2039lambda$contentsExcluded$6$orgapachetoolsantDirectoryScanner(TokenizedPath tokenizedPath, TokenizedPattern tokenizedPattern) {
        return tokenizedPattern.matchPath(tokenizedPath, isCaseSensitive());
    }

    protected boolean isExcluded(String str) {
        return isExcluded(new TokenizedPath(str));
    }

    private boolean isExcluded(final TokenizedPath tokenizedPath) {
        ensureNonPatternSetsReady();
        String string = tokenizedPath.toString();
        if (!isCaseSensitive()) {
            string = string.toUpperCase();
        }
        return this.excludeNonPatterns.containsKey(string) || Stream.of((Object[]) this.excludePatterns).anyMatch(new Predicate() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m2041lambda$isExcluded$7$orgapachetoolsantDirectoryScanner(tokenizedPath, (TokenizedPattern) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$isExcluded$7$org-apache-tools-ant-DirectoryScanner, reason: not valid java name */
    /* synthetic */ boolean m2041lambda$isExcluded$7$orgapachetoolsantDirectoryScanner(TokenizedPath tokenizedPath, TokenizedPattern tokenizedPattern) {
        return tokenizedPattern.matchPath(tokenizedPath, isCaseSensitive());
    }

    protected boolean isSelected(final String str, final File file) {
        FileSelector[] fileSelectorArr = this.selectors;
        return fileSelectorArr == null || Stream.of((Object[]) fileSelectorArr).allMatch(new Predicate() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda5
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.m2043lambda$isSelected$8$orgapachetoolsantDirectoryScanner(str, file, (FileSelector) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$isSelected$8$org-apache-tools-ant-DirectoryScanner, reason: not valid java name */
    /* synthetic */ boolean m2043lambda$isSelected$8$orgapachetoolsantDirectoryScanner(String str, File file, FileSelector fileSelector) {
        return fileSelector.isSelected(this.basedir, str, file);
    }

    @Override // org.apache.tools.ant.FileScanner
    public String[] getIncludedFiles() {
        String[] strArr;
        synchronized (this) {
            Vector<String> vector = this.filesIncluded;
            if (vector == null) {
                throw new IllegalStateException("Must call scan() first");
            }
            strArr = (String[]) vector.toArray(new String[0]);
        }
        Arrays.sort(strArr);
        return strArr;
    }

    public synchronized int getIncludedFilesCount() {
        Vector<String> vector;
        vector = this.filesIncluded;
        if (vector == null) {
            throw new IllegalStateException("Must call scan() first");
        }
        return vector.size();
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized String[] getNotIncludedFiles() {
        slowScan();
        return (String[]) this.filesNotIncluded.toArray(new String[0]);
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized String[] getExcludedFiles() {
        slowScan();
        return (String[]) this.filesExcluded.toArray(new String[0]);
    }

    @Override // org.apache.tools.ant.types.selectors.SelectorScanner
    public synchronized String[] getDeselectedFiles() {
        slowScan();
        return (String[]) this.filesDeselected.toArray(new String[0]);
    }

    @Override // org.apache.tools.ant.FileScanner
    public String[] getIncludedDirectories() {
        String[] strArr;
        synchronized (this) {
            Vector<String> vector = this.dirsIncluded;
            if (vector == null) {
                throw new IllegalStateException("Must call scan() first");
            }
            strArr = (String[]) vector.toArray(new String[0]);
        }
        Arrays.sort(strArr);
        return strArr;
    }

    public synchronized int getIncludedDirsCount() {
        Vector<String> vector;
        vector = this.dirsIncluded;
        if (vector == null) {
            throw new IllegalStateException("Must call scan() first");
        }
        return vector.size();
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized String[] getNotIncludedDirectories() {
        slowScan();
        return (String[]) this.dirsNotIncluded.toArray(new String[0]);
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized String[] getExcludedDirectories() {
        slowScan();
        return (String[]) this.dirsExcluded.toArray(new String[0]);
    }

    @Override // org.apache.tools.ant.types.selectors.SelectorScanner
    public synchronized String[] getDeselectedDirectories() {
        slowScan();
        return (String[]) this.dirsDeselected.toArray(new String[0]);
    }

    public synchronized String[] getNotFollowedSymlinks() {
        String[] strArr;
        synchronized (this) {
            strArr = (String[]) this.notFollowedSymlinks.toArray(new String[0]);
        }
        return strArr;
        Arrays.sort(strArr);
        return strArr;
    }

    @Override // org.apache.tools.ant.FileScanner
    public synchronized void addDefaultExcludes() {
        Stream map = Stream.of((Object[]) getDefaultExcludes()).map(new Function() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda7
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((String) obj).replace(FastIgnoreRule.PATH_SEPARATOR, File.separatorChar).replace('\\', File.separatorChar);
            }
        });
        String[] strArr = this.excludes;
        if (strArr != null) {
            map = Stream.concat(Stream.of((Object[]) strArr), map);
        }
        this.excludes = (String[]) map.toArray(new IntFunction() { // from class: org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda8
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return DirectoryScanner.lambda$addDefaultExcludes$10(i);
            }
        });
    }

    static /* synthetic */ String[] lambda$addDefaultExcludes$10(int i) {
        return new String[i];
    }

    @Override // org.apache.tools.ant.types.ResourceFactory
    public synchronized Resource getResource(String str) {
        return new FileResource(this.basedir, str);
    }

    private boolean hasBeenScanned(String str) {
        return !this.scannedDirs.add(str);
    }

    Set<String> getScannedDirs() {
        return this.scannedDirs;
    }

    private synchronized void clearCaches() {
        this.includeNonPatterns.clear();
        this.excludeNonPatterns.clear();
        this.includePatterns = null;
        this.excludePatterns = null;
        this.areNonPatternSetsReady = false;
    }

    synchronized void ensureNonPatternSetsReady() {
        if (!this.areNonPatternSetsReady) {
            this.includePatterns = fillNonPatternSet(this.includeNonPatterns, this.includes);
            this.excludePatterns = fillNonPatternSet(this.excludeNonPatterns, this.excludes);
            this.areNonPatternSetsReady = true;
        }
    }

    private TokenizedPattern[] fillNonPatternSet(Map<String, TokenizedPath> map, String[] strArr) {
        ArrayList arrayList = new ArrayList(strArr.length);
        for (String upperCase : strArr) {
            if (SelectorUtils.hasWildcards(upperCase)) {
                arrayList.add(new TokenizedPattern(upperCase));
            } else {
                if (!isCaseSensitive()) {
                    upperCase = upperCase.toUpperCase();
                }
                map.put(upperCase, new TokenizedPath(upperCase));
            }
        }
        return (TokenizedPattern[]) arrayList.toArray(new TokenizedPattern[0]);
    }

    private boolean causesIllegalSymlinkLoop(String str, File file, Deque<String> deque) {
        Path path;
        try {
            if (file == null) {
                path = Paths.get(str, new String[0]);
            } else {
                path = Paths.get(file.toPath().toString(), str);
            }
            if (deque.size() >= this.maxLevelsOfSymlinks && Collections.frequency(deque, str) >= this.maxLevelsOfSymlinks && Files.isSymbolicLink(path)) {
                ArrayList arrayList = new ArrayList();
                String canonicalPath = FILE_UTILS.resolveFile(file, str).getCanonicalPath();
                arrayList.add(canonicalPath);
                StringBuilder sb = new StringBuilder();
                for (String str2 : deque) {
                    sb.append("../");
                    if (str.equals(str2)) {
                        arrayList.add(FILE_UTILS.resolveFile(file, ((Object) sb) + str2).getCanonicalPath());
                        if (arrayList.size() > this.maxLevelsOfSymlinks && Collections.frequency(arrayList, canonicalPath) > this.maxLevelsOfSymlinks) {
                            return true;
                        }
                    }
                }
            }
            return false;
        } catch (IOException e) {
            throw new BuildException("Caught error while checking for symbolic links", e);
        }
    }
}
