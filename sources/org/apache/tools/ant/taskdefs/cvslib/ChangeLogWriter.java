package org.apache.tools.ant.taskdefs.cvslib;

import androidx.core.app.NotificationCompat;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.TimeZone;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.util.DOMElementWriter;
import org.apache.tools.ant.util.DOMUtils;
import org.apache.tools.ant.util.DateUtils;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

/* JADX INFO: loaded from: classes2.dex */
public class ChangeLogWriter {
    private static final DOMElementWriter DOM_WRITER = new DOMElementWriter();
    private final SimpleDateFormat outputDate;
    private SimpleDateFormat outputTime;

    public ChangeLogWriter() {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(DateUtils.ISO8601_DATE_PATTERN);
        this.outputDate = simpleDateFormat;
        this.outputTime = new SimpleDateFormat("HH:mm");
        TimeZone timeZone = TimeZone.getTimeZone("UTC");
        simpleDateFormat.setTimeZone(timeZone);
        this.outputTime.setTimeZone(timeZone);
    }

    public void printChangeLog(PrintWriter printWriter, CVSEntry[] cVSEntryArr) {
        try {
            printWriter.println("<?xml version=\"1.0\" encoding=\"UTF-8\"?>");
            Document documentNewDocument = DOMUtils.newDocument();
            Element elementCreateElement = documentNewDocument.createElement("changelog");
            DOM_WRITER.openElement(elementCreateElement, printWriter, 0, "\t");
            printWriter.println();
            for (CVSEntry cVSEntry : cVSEntryArr) {
                printEntry(documentNewDocument, printWriter, cVSEntry);
            }
            DOM_WRITER.closeElement(elementCreateElement, printWriter, 0, "\t", true);
            printWriter.flush();
            printWriter.close();
        } catch (IOException e) {
            throw new BuildException(e);
        }
    }

    private void printEntry(Document document, PrintWriter printWriter, CVSEntry cVSEntry) throws IOException {
        Element elementCreateElement = document.createElement("entry");
        DOMUtils.appendTextElement(elementCreateElement, "date", this.outputDate.format(cVSEntry.getDate()));
        DOMUtils.appendTextElement(elementCreateElement, "time", this.outputTime.format(cVSEntry.getDate()));
        DOMUtils.appendCDATAElement(elementCreateElement, "author", cVSEntry.getAuthor());
        for (RCSFile rCSFile : cVSEntry.getFiles()) {
            Element elementCreateChildElement = DOMUtils.createChildElement(elementCreateElement, "file");
            DOMUtils.appendCDATAElement(elementCreateChildElement, "name", rCSFile.getName());
            DOMUtils.appendTextElement(elementCreateChildElement, "revision", rCSFile.getRevision());
            String previousRevision = rCSFile.getPreviousRevision();
            if (previousRevision != null) {
                DOMUtils.appendTextElement(elementCreateChildElement, "prevrevision", previousRevision);
            }
        }
        DOMUtils.appendCDATAElement(elementCreateElement, NotificationCompat.CATEGORY_MESSAGE, cVSEntry.getComment());
        DOM_WRITER.write(elementCreateElement, printWriter, 1, "\t");
    }
}
