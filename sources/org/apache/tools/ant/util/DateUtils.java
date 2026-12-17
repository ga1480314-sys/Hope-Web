package org.apache.tools.ant.util;

import java.text.ChoiceFormat;
import java.text.DateFormat;
import java.text.MessageFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;
import java.util.function.Supplier;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.apache.commons.lang3.time.TimeZones;
import org.apache.tools.tar.TarConstants;
import org.eclipse.jgit.transport.WalkEncryption;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
public final class DateUtils {

    @Deprecated
    public static final DateFormat DATE_HEADER_FORMAT = new SimpleDateFormat("EEE, dd MMM yyyy HH:mm:ss ", Locale.US);
    private static final DateFormat DATE_HEADER_FORMAT_INT = new SimpleDateFormat("EEE, dd MMM yyyy HH:mm:ss ", Locale.US);
    public static final ThreadLocal<DateFormat> EN_US_DATE_FORMAT_MIN;
    public static final ThreadLocal<DateFormat> EN_US_DATE_FORMAT_SEC;
    public static final String ISO8601_DATETIME_PATTERN = "yyyy-MM-dd'T'HH:mm:ss";
    public static final String ISO8601_DATE_PATTERN = "yyyy-MM-dd";
    public static final String ISO8601_TIME_PATTERN = "HH:mm:ss";
    private static final double[] LIMITS;
    private static final ChoiceFormat MINUTES_FORMAT;
    private static final String[] MINUTES_PART;
    private static final MessageFormat MINUTE_SECONDS;
    private static final int ONE_HOUR = 60;
    private static final int ONE_MINUTE = 60;
    private static final int ONE_SECOND = 1000;
    private static final ChoiceFormat SECONDS_FORMAT;
    private static final String[] SECONDS_PART;
    private static final int TEN = 10;
    private static final ThreadLocal<DateFormat> iso8601WithTimeZone;
    private static final Pattern iso8601normalizer;

    static {
        MessageFormat messageFormat = new MessageFormat("{0}{1}");
        MINUTE_SECONDS = messageFormat;
        double[] dArr = {0.0d, 1.0d, 2.0d};
        LIMITS = dArr;
        String[] strArr = {"", "1 minute ", "{0,number,###############} minutes "};
        MINUTES_PART = strArr;
        String[] strArr2 = {"0 seconds", "1 second", "{1,number} seconds"};
        SECONDS_PART = strArr2;
        ChoiceFormat choiceFormat = new ChoiceFormat(dArr, strArr);
        MINUTES_FORMAT = choiceFormat;
        ChoiceFormat choiceFormat2 = new ChoiceFormat(dArr, strArr2);
        SECONDS_FORMAT = choiceFormat2;
        final Supplier supplier = new Supplier() { // from class: org.apache.tools.ant.util.DateUtils$$ExternalSyntheticLambda0
            @Override // java.util.function.Supplier
            public final Object get() {
                return DateUtils.lambda$static$0();
            }
        };
        EN_US_DATE_FORMAT_MIN = new ThreadLocal() { // from class: org.apache.tools.ant.util.DateUtils$$ExternalSyntheticThreadLocal3
            @Override // java.lang.ThreadLocal
            protected /* synthetic */ Object initialValue() {
                return supplier.get();
            }
        };
        final Supplier supplier2 = new Supplier() { // from class: org.apache.tools.ant.util.DateUtils$$ExternalSyntheticLambda1
            @Override // java.util.function.Supplier
            public final Object get() {
                return DateUtils.lambda$static$1();
            }
        };
        EN_US_DATE_FORMAT_SEC = new ThreadLocal() { // from class: org.apache.tools.ant.util.DateUtils$$ExternalSyntheticThreadLocal3
            @Override // java.lang.ThreadLocal
            protected /* synthetic */ Object initialValue() {
                return supplier2.get();
            }
        };
        messageFormat.setFormat(0, choiceFormat);
        messageFormat.setFormat(1, choiceFormat2);
        final Supplier supplier3 = new Supplier() { // from class: org.apache.tools.ant.util.DateUtils$$ExternalSyntheticLambda2
            @Override // java.util.function.Supplier
            public final Object get() {
                return DateUtils.lambda$static$2();
            }
        };
        iso8601WithTimeZone = new ThreadLocal() { // from class: org.apache.tools.ant.util.DateUtils$$ExternalSyntheticThreadLocal3
            @Override // java.lang.ThreadLocal
            protected /* synthetic */ Object initialValue() {
                return supplier3.get();
            }
        };
        iso8601normalizer = Pattern.compile("^(\\d{4,}-\\d{2}-\\d{2})[Tt ](\\d{2}:\\d{2}(:\\d{2}(\\.\\d{3})?)?) ?(?:Z|([+-]\\d{2})(?::?(\\d{2}))?)?$");
    }

    static /* synthetic */ DateFormat lambda$static$0() {
        return new SimpleDateFormat("MM/dd/yyyy hh:mm a", Locale.US);
    }

    static /* synthetic */ DateFormat lambda$static$1() {
        return new SimpleDateFormat("MM/dd/yyyy hh:mm:ss a", Locale.US);
    }

    private DateUtils() {
    }

    public static String format(long j, String str) {
        return format(new Date(j), str);
    }

    public static String format(Date date, String str) {
        return createDateFormat(str).format(date);
    }

    public static String formatElapsedTime(long j) {
        long j2 = j / 1000;
        return MINUTE_SECONDS.format(new Object[]{Long.valueOf(j2 / 60), Long.valueOf(j2 % 60)});
    }

    private static DateFormat createDateFormat(String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(str);
        simpleDateFormat.setTimeZone(TimeZone.getTimeZone(TimeZones.GMT_ID));
        simpleDateFormat.setLenient(true);
        return simpleDateFormat;
    }

    public static int getPhaseOfMoon(Calendar calendar) {
        int i = calendar.get(6);
        int i2 = ((calendar.get(1) - 1900) % 19) + 1;
        int i3 = ((i2 * 11) + 18) % 30;
        if ((i3 == 25 && i2 > 11) || i3 == 24) {
            i3++;
        }
        return (((((i + i3) * 6) + 11) % 177) / 22) & 7;
    }

    public static String getDateForHeader() {
        String str;
        Calendar calendar = Calendar.getInstance();
        int offset = calendar.getTimeZone().getOffset(calendar.get(0), calendar.get(1), calendar.get(2), calendar.get(5), calendar.get(7), calendar.get(14));
        StringBuilder sb = new StringBuilder(offset < 0 ? "-" : Marker.ANY_NON_NULL_MARKER);
        int iAbs = Math.abs(offset);
        int i = iAbs / 3600000;
        int i2 = (iAbs / 60000) - (i * 60);
        if (i < 10) {
            sb.append(WalkEncryption.Vals.DEFAULT_VERS);
        }
        sb.append(i);
        if (i2 < 10) {
            sb.append(WalkEncryption.Vals.DEFAULT_VERS);
        }
        sb.append(i2);
        DateFormat dateFormat = DATE_HEADER_FORMAT_INT;
        synchronized (dateFormat) {
            str = dateFormat.format(calendar.getTime()) + sb.toString();
        }
        return str;
    }

    public static Date parseDateFromHeader(String str) throws ParseException {
        Date date;
        DateFormat dateFormat = DATE_HEADER_FORMAT_INT;
        synchronized (dateFormat) {
            date = dateFormat.parse(str);
        }
        return date;
    }

    public static Date parseIso8601DateTime(String str) throws ParseException {
        return new SimpleDateFormat(ISO8601_DATETIME_PATTERN).parse(str);
    }

    public static Date parseIso8601Date(String str) throws ParseException {
        return new SimpleDateFormat(ISO8601_DATE_PATTERN).parse(str);
    }

    public static Date parseIso8601DateTimeOrDate(String str) throws ParseException {
        try {
            return parseIso8601DateTime(str);
        } catch (ParseException unused) {
            return parseIso8601Date(str);
        }
    }

    static /* synthetic */ DateFormat lambda$static$2() {
        return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS Z");
    }

    public static Date parseLenientDateTime(String str) throws ParseException {
        try {
            try {
                try {
                    return new Date(Long.parseLong(str));
                } catch (ParseException unused) {
                    Matcher matcher = iso8601normalizer.matcher(str);
                    if (!matcher.find()) {
                        throw new ParseException(str, 0);
                    }
                    StringBuilder sbAppend = new StringBuilder().append(matcher.group(1));
                    String str2 = org.apache.commons.lang3.StringUtils.SPACE;
                    StringBuilder sbAppend2 = sbAppend.append(org.apache.commons.lang3.StringUtils.SPACE).append(matcher.group(3) == null ? matcher.group(2) + ":00" : matcher.group(2));
                    if (matcher.group(4) == null) {
                        str2 = ".000 ";
                    }
                    return iso8601WithTimeZone.get().parse(sbAppend2.append(str2).append(matcher.group(5) == null ? "+00" : matcher.group(5)).append(matcher.group(6) == null ? TarConstants.VERSION_POSIX : matcher.group(6)).toString());
                }
            } catch (ParseException unused2) {
                return EN_US_DATE_FORMAT_SEC.get().parse(str);
            }
        } catch (NumberFormatException unused3) {
            return EN_US_DATE_FORMAT_MIN.get().parse(str);
        }
    }
}
