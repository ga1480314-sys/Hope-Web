package org.apache.tools.ant.taskdefs.cvslib;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.UnsupportedEncodingException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.StringTokenizer;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.AbstractCvsTask;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.apache.tools.ant.util.DOMElementWriter;
import org.apache.tools.ant.util.DOMUtils;
import org.apache.tools.ant.util.FileUtils;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

/* JADX INFO: loaded from: classes2.dex */
public class CvsTagDiff extends AbstractCvsTask {
    static final String FILE_HAS_CHANGED = " changed from revision ";
    static final String FILE_IS_NEW = " is new;";
    static final String FILE_STRING = "File ";
    static final String FILE_WAS_REMOVED = " is removed";
    static final String REVISION = "revision ";
    static final String TO_STRING = " to ";
    private File mydestfile;
    private String myendDate;
    private String myendTag;
    private String mypackage;
    private String mystartDate;
    private String mystartTag;
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final DOMElementWriter DOM_WRITER = new DOMElementWriter();
    static final int FILE_STRING_LENGTH = 5;
    private boolean ignoreRemoved = false;
    private List<String> packageNames = new ArrayList();
    private String[] packageNamePrefixes = null;
    private int[] packageNamePrefixLengths = null;

    @Override // org.apache.tools.ant.taskdefs.AbstractCvsTask
    public void setPackage(String str) {
        this.mypackage = str;
    }

    public void setStartTag(String str) {
        this.mystartTag = str;
    }

    public void setStartDate(String str) {
        this.mystartDate = str;
    }

    public void setEndTag(String str) {
        this.myendTag = str;
    }

    public void setEndDate(String str) {
        this.myendDate = str;
    }

    public void setDestFile(File file) {
        this.mydestfile = file;
    }

    public void setIgnoreRemoved(boolean z) {
        this.ignoreRemoved = z;
    }

    @Override // org.apache.tools.ant.taskdefs.AbstractCvsTask, org.apache.tools.ant.Task
    public void execute() throws Throwable {
        File fileCreateTempFile;
        validate();
        addCommandArgument("rdiff");
        addCommandArgument("-s");
        if (this.mystartTag != null) {
            addCommandArgument("-r");
            addCommandArgument(this.mystartTag);
        } else {
            addCommandArgument(MSVSSConstants.FLAG_CODEDIFF);
            addCommandArgument(this.mystartDate);
        }
        if (this.myendTag != null) {
            addCommandArgument("-r");
            addCommandArgument(this.myendTag);
        } else {
            addCommandArgument(MSVSSConstants.FLAG_CODEDIFF);
            addCommandArgument(this.myendDate);
        }
        setCommand("");
        try {
            handlePackageNames();
            fileCreateTempFile = FILE_UTILS.createTempFile(getProject(), "cvstagdiff", ".log", null, true, true);
            try {
                setOutput(fileCreateTempFile);
                super.execute();
                writeTagDiff(parseRDiff(fileCreateTempFile));
                this.packageNamePrefixes = null;
                this.packageNamePrefixLengths = null;
                this.packageNames.clear();
                if (fileCreateTempFile != null) {
                    fileCreateTempFile.delete();
                }
            } catch (Throwable th) {
                th = th;
                this.packageNamePrefixes = null;
                this.packageNamePrefixLengths = null;
                this.packageNames.clear();
                if (fileCreateTempFile != null) {
                    fileCreateTempFile.delete();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            fileCreateTempFile = null;
        }
    }

    private CvsTagEntry[] parseRDiff(File file) throws BuildException {
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
            try {
                ArrayList arrayList = new ArrayList();
                for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
                    String strRemovePackageName = removePackageName(line, this.packageNamePrefixes, this.packageNamePrefixLengths);
                    if (strRemovePackageName != null && !doFileIsNew(arrayList, strRemovePackageName) && !doFileHasChanged(arrayList, strRemovePackageName)) {
                        doFileWasRemoved(arrayList, strRemovePackageName);
                    }
                }
                CvsTagEntry[] cvsTagEntryArr = (CvsTagEntry[]) arrayList.toArray(new CvsTagEntry[0]);
                bufferedReader.close();
                return cvsTagEntryArr;
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            throw new BuildException("Error in parsing", e);
        }
    }

    private boolean doFileIsNew(List<CvsTagEntry> list, String str) {
        int iIndexOf = str.indexOf(FILE_IS_NEW);
        if (iIndexOf == -1) {
            return false;
        }
        String strSubstring = str.substring(0, iIndexOf);
        int iIndexOf2 = str.indexOf(REVISION, iIndexOf);
        CvsTagEntry cvsTagEntry = new CvsTagEntry(strSubstring, iIndexOf2 != -1 ? str.substring(iIndexOf2 + 9) : null);
        list.add(cvsTagEntry);
        log(cvsTagEntry.toString(), 3);
        return true;
    }

    private boolean doFileHasChanged(List<CvsTagEntry> list, String str) {
        int iIndexOf = str.indexOf(FILE_HAS_CHANGED);
        if (iIndexOf == -1) {
            return false;
        }
        String strSubstring = str.substring(0, iIndexOf);
        int iIndexOf2 = str.indexOf(TO_STRING, iIndexOf);
        CvsTagEntry cvsTagEntry = new CvsTagEntry(strSubstring, str.substring(iIndexOf2 + 4), str.substring(iIndexOf + 23, iIndexOf2));
        list.add(cvsTagEntry);
        log(cvsTagEntry.toString(), 3);
        return true;
    }

    private boolean doFileWasRemoved(List<CvsTagEntry> list, String str) {
        int iIndexOf;
        if (this.ignoreRemoved || (iIndexOf = str.indexOf(FILE_WAS_REMOVED)) == -1) {
            return false;
        }
        String strSubstring = str.substring(0, iIndexOf);
        int iIndexOf2 = str.indexOf(REVISION, iIndexOf);
        CvsTagEntry cvsTagEntry = new CvsTagEntry(strSubstring, null, iIndexOf2 != -1 ? str.substring(iIndexOf2 + 9) : null);
        list.add(cvsTagEntry);
        log(cvsTagEntry.toString(), 3);
        return true;
    }

    private void writeTagDiff(CvsTagEntry[] cvsTagEntryArr) throws BuildException {
        try {
            PrintWriter printWriter = new PrintWriter(new OutputStreamWriter(Files.newOutputStream(this.mydestfile.toPath(), new OpenOption[0]), StandardCharsets.UTF_8));
            try {
                printWriter.println("<?xml version=\"1.0\" encoding=\"UTF-8\"?>");
                Document documentNewDocument = DOMUtils.newDocument();
                Element elementCreateElement = documentNewDocument.createElement("tagdiff");
                String str = this.mystartTag;
                if (str != null) {
                    elementCreateElement.setAttribute("startTag", str);
                } else {
                    elementCreateElement.setAttribute("startDate", this.mystartDate);
                }
                String str2 = this.myendTag;
                if (str2 != null) {
                    elementCreateElement.setAttribute("endTag", str2);
                } else {
                    elementCreateElement.setAttribute("endDate", this.myendDate);
                }
                elementCreateElement.setAttribute("cvsroot", getCvsRoot());
                elementCreateElement.setAttribute("package", UByte$$ExternalSyntheticBackport0.m(",", this.packageNames));
                DOM_WRITER.openElement(elementCreateElement, printWriter, 0, "\t");
                printWriter.println();
                for (CvsTagEntry cvsTagEntry : cvsTagEntryArr) {
                    writeTagEntry(documentNewDocument, printWriter, cvsTagEntry);
                }
                DOM_WRITER.closeElement(elementCreateElement, printWriter, 0, "\t", true);
                printWriter.flush();
                if (printWriter.checkError()) {
                    throw new IOException("Encountered an error writing tagdiff");
                }
                printWriter.close();
            } catch (Throwable th) {
                try {
                    printWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (UnsupportedEncodingException e) {
            log(e.toString(), 0);
        } catch (IOException e2) {
            throw new BuildException(e2.toString(), e2);
        }
    }

    private void writeTagEntry(Document document, PrintWriter printWriter, CvsTagEntry cvsTagEntry) throws IOException {
        Element elementCreateElement = document.createElement("entry");
        Element elementCreateChildElement = DOMUtils.createChildElement(elementCreateElement, "file");
        DOMUtils.appendCDATAElement(elementCreateChildElement, "name", cvsTagEntry.getFile());
        if (cvsTagEntry.getRevision() != null) {
            DOMUtils.appendTextElement(elementCreateChildElement, "revision", cvsTagEntry.getRevision());
        }
        if (cvsTagEntry.getPreviousRevision() != null) {
            DOMUtils.appendTextElement(elementCreateChildElement, "prevrevision", cvsTagEntry.getPreviousRevision());
        }
        DOM_WRITER.write(elementCreateElement, printWriter, 1, "\t");
    }

    private void validate() throws BuildException {
        if (this.mypackage == null && getModules().isEmpty()) {
            throw new BuildException("Package/module must be set.");
        }
        if (this.mydestfile == null) {
            throw new BuildException("Destfile must be set.");
        }
        String str = this.mystartTag;
        if (str == null && this.mystartDate == null) {
            throw new BuildException("Start tag or start date must be set.");
        }
        if (str != null && this.mystartDate != null) {
            throw new BuildException("Only one of start tag and start date must be set.");
        }
        String str2 = this.myendTag;
        if (str2 == null && this.myendDate == null) {
            throw new BuildException("End tag or end date must be set.");
        }
        if (str2 != null && this.myendDate != null) {
            throw new BuildException("Only one of end tag and end date must be set.");
        }
    }

    private void handlePackageNames() {
        if (this.mypackage != null) {
            StringTokenizer stringTokenizer = new StringTokenizer(this.mypackage);
            while (stringTokenizer.hasMoreTokens()) {
                String strNextToken = stringTokenizer.nextToken();
                this.packageNames.add(strNextToken);
                addCommandArgument(strNextToken);
            }
        }
        Iterator<AbstractCvsTask.Module> it = getModules().iterator();
        while (it.hasNext()) {
            this.packageNames.add(it.next().getName());
        }
        this.packageNamePrefixes = new String[this.packageNames.size()];
        this.packageNamePrefixLengths = new int[this.packageNames.size()];
        int i = 0;
        while (true) {
            String[] strArr = this.packageNamePrefixes;
            if (i >= strArr.length) {
                return;
            }
            strArr[i] = FILE_STRING + this.packageNames.get(i) + "/";
            this.packageNamePrefixLengths[i] = this.packageNamePrefixes[i].length();
            i++;
        }
    }

    private static String removePackageName(String str, String[] strArr, int[] iArr) {
        if (str.length() < FILE_STRING_LENGTH) {
            return null;
        }
        for (int i = 0; i < strArr.length; i++) {
            if (str.startsWith(strArr[i])) {
                return str.substring(iArr[i]);
            }
        }
        return str.substring(FILE_STRING_LENGTH);
    }
}
