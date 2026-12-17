package org.apache.tools.ant.taskdefs.cvslib;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.Hashtable;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.StringTokenizer;
import java.util.TimeZone;
import java.util.function.Function;
import java.util.stream.Stream;
import org.apache.tools.ant.taskdefs.AbstractCvsTask;
import org.apache.tools.ant.taskdefs.BindTargets$$ExternalSyntheticLambda2;

/* JADX INFO: loaded from: classes2.dex */
class ChangeLogParser {
    private static final int GET_COMMENT = 3;
    private static final int GET_DATE = 2;
    private static final int GET_FILE = 1;
    private static final int GET_PREVIOUS_REV = 5;
    private static final int GET_REVISION = 4;
    private String author;
    private String comment;
    private final SimpleDateFormat cvs1129InputDate;
    private String date;
    private final Map<String, CVSEntry> entries;
    private String file;
    private final SimpleDateFormat inputDate;
    private final int[] moduleNameLengths;
    private final String[] moduleNames;
    private String previousRevision;
    private final boolean remote;
    private String revision;
    private int status;

    public ChangeLogParser() {
        this(false, "", Collections.emptyList());
    }

    public ChangeLogParser(boolean z, String str, List<AbstractCvsTask.Module> list) {
        this.inputDate = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss", Locale.US);
        this.cvs1129InputDate = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss Z", Locale.US);
        this.status = 1;
        this.entries = new Hashtable();
        this.remote = z;
        ArrayList arrayList = new ArrayList();
        if (str != null) {
            StringTokenizer stringTokenizer = new StringTokenizer(str);
            while (stringTokenizer.hasMoreTokens()) {
                arrayList.add(stringTokenizer.nextToken());
            }
        }
        Stream<R> map = list.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.cvslib.ChangeLogParser$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((AbstractCvsTask.Module) obj).getName();
            }
        });
        Objects.requireNonNull(arrayList);
        map.forEach(new BindTargets$$ExternalSyntheticLambda2(arrayList));
        int i = 0;
        String[] strArr = (String[]) arrayList.toArray(new String[0]);
        this.moduleNames = strArr;
        this.moduleNameLengths = new int[strArr.length];
        while (true) {
            String[] strArr2 = this.moduleNames;
            if (i < strArr2.length) {
                this.moduleNameLengths[i] = strArr2[i].length();
                i++;
            } else {
                TimeZone timeZone = TimeZone.getTimeZone("UTC");
                this.inputDate.setTimeZone(timeZone);
                this.cvs1129InputDate.setTimeZone(timeZone);
                return;
            }
        }
    }

    public CVSEntry[] getEntrySetAsArray() {
        return (CVSEntry[]) this.entries.values().toArray(new CVSEntry[0]);
    }

    public void stdout(String str) {
        int i = this.status;
        if (i == 1) {
            reset();
            processFile(str);
            return;
        }
        if (i == 2) {
            processDate(str);
            return;
        }
        if (i == 3) {
            processComment(str);
        } else if (i == 4) {
            processRevision(str);
        } else {
            if (i != 5) {
                return;
            }
            processGetPreviousRevision(str);
        }
    }

    private void processComment(String str) {
        if ("=============================================================================".equals(str)) {
            this.comment = this.comment.substring(0, this.comment.length() - System.lineSeparator().length());
            saveEntry();
            this.status = 1;
            return;
        }
        if ("----------------------------".equals(str)) {
            this.comment = this.comment.substring(0, this.comment.length() - System.lineSeparator().length());
            this.status = 5;
            return;
        }
        this.comment += str + System.lineSeparator();
    }

    private void processFile(String str) {
        if (!this.remote && str.startsWith("Working file:")) {
            this.file = str.substring(14);
            this.status = 4;
            return;
        }
        if (this.remote && str.startsWith("RCS file:")) {
            int i = 0;
            int i2 = 0;
            while (true) {
                String[] strArr = this.moduleNames;
                if (i2 >= strArr.length) {
                    break;
                }
                int iIndexOf = str.indexOf(strArr[i2]);
                if (iIndexOf >= 0) {
                    i = iIndexOf + this.moduleNameLengths[i2] + 1;
                    break;
                }
                i2++;
            }
            int iIndexOf2 = str.indexOf(",v");
            if (iIndexOf2 == -1) {
                this.file = str.substring(i);
            } else {
                this.file = str.substring(i, iIndexOf2);
            }
            this.status = 4;
        }
    }

    private void processRevision(String str) {
        if (str.startsWith("revision")) {
            this.revision = str.substring(9);
            this.status = 2;
        } else if (str.startsWith("======")) {
            this.status = 1;
        }
    }

    private void processDate(String str) {
        if (str.startsWith("date:")) {
            int iIndexOf = str.indexOf(59);
            this.date = str.substring(6, iIndexOf);
            int iIndexOf2 = str.indexOf("author: ", iIndexOf + 1);
            this.author = str.substring(8 + iIndexOf2, str.indexOf(59, iIndexOf2 + 1));
            this.status = 3;
            this.comment = "";
        }
    }

    private void processGetPreviousRevision(String str) {
        if (!str.startsWith("revision ")) {
            throw new IllegalStateException("Unexpected line from CVS: " + str);
        }
        this.previousRevision = str.substring(9);
        saveEntry();
        this.revision = this.previousRevision;
        this.status = 2;
    }

    private void saveEntry() {
        this.entries.computeIfAbsent(this.date + this.author + this.comment, new Function() { // from class: org.apache.tools.ant.taskdefs.cvslib.ChangeLogParser$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2091lambda$saveEntry$0$orgapachetoolsanttaskdefscvslibChangeLogParser((String) obj);
            }
        }).addFile(this.file, this.revision, this.previousRevision);
    }

    /* JADX INFO: renamed from: lambda$saveEntry$0$org-apache-tools-ant-taskdefs-cvslib-ChangeLogParser, reason: not valid java name */
    /* synthetic */ CVSEntry m2091lambda$saveEntry$0$orgapachetoolsanttaskdefscvslibChangeLogParser(String str) {
        return new CVSEntry(parseDate(this.date), this.author, this.comment);
    }

    private Date parseDate(String str) {
        try {
            try {
                return this.inputDate.parse(str);
            } catch (ParseException unused) {
                return this.cvs1129InputDate.parse(str);
            }
        } catch (ParseException unused2) {
            throw new IllegalStateException("Invalid date format: " + str);
        }
    }

    public void reset() {
        this.file = null;
        this.date = null;
        this.author = null;
        this.comment = null;
        this.revision = null;
        this.previousRevision = null;
    }
}
