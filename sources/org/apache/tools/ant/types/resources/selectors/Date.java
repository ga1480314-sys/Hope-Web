package org.apache.tools.ant.types.resources.selectors;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Locale;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.TimeComparison;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class Date implements ResourceSelector {
    private static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static final String MILLIS_OR_DATETIME = "Either the millis or the datetime attribute must be set.";
    private Long millis = null;
    private String dateTime = null;
    private String pattern = null;
    private TimeComparison when = TimeComparison.EQUAL;
    private long granularity = FILE_UTILS.getFileTimestampGranularity();

    public synchronized void setMillis(long j) {
        this.millis = Long.valueOf(j);
    }

    public synchronized long getMillis() {
        Long l;
        l = this.millis;
        return l == null ? -1L : l.longValue();
    }

    public synchronized void setDateTime(String str) {
        this.dateTime = str;
        this.millis = null;
    }

    public synchronized String getDatetime() {
        return this.dateTime;
    }

    public synchronized void setGranularity(long j) {
        this.granularity = j;
    }

    public synchronized long getGranularity() {
        return this.granularity;
    }

    public synchronized void setPattern(String str) {
        this.pattern = str;
    }

    public synchronized String getPattern() {
        return this.pattern;
    }

    public synchronized void setWhen(TimeComparison timeComparison) {
        this.when = timeComparison;
    }

    public synchronized TimeComparison getWhen() {
        return this.when;
    }

    @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelector
    public synchronized boolean isSelected(Resource resource) {
        SimpleDateFormat simpleDateFormat;
        if (this.dateTime == null && this.millis == null) {
            throw new BuildException(MILLIS_OR_DATETIME);
        }
        if (this.millis == null) {
            String str = this.pattern;
            String str2 = str == null ? "MM/dd/yyyy hh:mm a" : str;
            if (str == null) {
                simpleDateFormat = new SimpleDateFormat(str2, Locale.US);
            } else {
                simpleDateFormat = new SimpleDateFormat(str2);
            }
            try {
                long time = simpleDateFormat.parse(this.dateTime).getTime();
                if (time < 0) {
                    throw new BuildException("Date of %s results in negative milliseconds value relative to epoch (January 1, 1970, 00:00:00 GMT).", this.dateTime);
                }
                setMillis(time);
            } catch (ParseException unused) {
                throw new BuildException("Date of %s Cannot be parsed correctly. It should be in '%s' format.", this.dateTime, str2);
            }
        }
        return this.when.evaluate(resource.getLastModified(), this.millis.longValue(), this.granularity);
    }
}
