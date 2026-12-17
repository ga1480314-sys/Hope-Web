package org.apache.tools.ant.taskdefs;

import java.text.SimpleDateFormat;
import java.time.Instant;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Optional;
import java.util.StringTokenizer;
import java.util.TimeZone;
import java.util.Vector;
import java.util.function.BiFunction;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Supplier;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Location;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class Tstamp extends Task {
    private static final String ENV_SOURCE_DATE_EPOCH = "SOURCE_DATE_EPOCH";
    private List<CustomFormat> customFormats = new Vector();
    private String prefix = "";

    public static /* synthetic */ Date $r8$lambda$tEtGiFiegEPrGx3TrhGy1LJM4ic() {
        return new Date();
    }

    public void setPrefix(String str) {
        this.prefix = str;
        if (str.endsWith(BranchConfig.LOCAL_REPOSITORY)) {
            return;
        }
        this.prefix += BranchConfig.LOCAL_REPOSITORY;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        try {
            final Date now = getNow();
            String str = System.getenv(ENV_SOURCE_DATE_EPOCH);
            if (str != null) {
                try {
                    Date date = new Date(Long.parseLong(str) * 1000);
                    try {
                        log("Honouring environment variable SOURCE_DATE_EPOCH which has been set to " + str);
                        now = date;
                    } catch (NumberFormatException unused) {
                        now = date;
                        log("Ignoring invalid value '" + str + "' for SOURCE_DATE_EPOCH environment variable", 4);
                    }
                } catch (NumberFormatException unused2) {
                }
            }
            this.customFormats.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.Tstamp$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m2088lambda$execute$0$orgapachetoolsanttaskdefsTstamp(now, (Tstamp.CustomFormat) obj);
                }
            });
            setProperty("DSTAMP", new SimpleDateFormat("yyyyMMdd").format(now));
            setProperty("TSTAMP", new SimpleDateFormat("HHmm").format(now));
            setProperty("TODAY", new SimpleDateFormat("MMMM d yyyy", Locale.US).format(now));
        } catch (Exception e) {
            throw new BuildException(e);
        }
    }

    /* JADX INFO: renamed from: lambda$execute$0$org-apache-tools-ant-taskdefs-Tstamp, reason: not valid java name */
    /* synthetic */ void m2088lambda$execute$0$orgapachetoolsanttaskdefsTstamp(Date date, CustomFormat customFormat) {
        customFormat.execute(getProject(), date, getLocation());
    }

    public CustomFormat createFormat() {
        CustomFormat customFormat = new CustomFormat();
        this.customFormats.add(customFormat);
        return customFormat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setProperty(String str, String str2) {
        getProject().setNewProperty(this.prefix + str, str2);
    }

    protected Date getNow() {
        Optional<Date> now = getNow(MagicNames.TSTAMP_NOW_ISO, new Function() { // from class: org.apache.tools.ant.taskdefs.Tstamp$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Date.from(Instant.parse((String) obj));
            }
        }, new BiFunction() { // from class: org.apache.tools.ant.taskdefs.Tstamp$$ExternalSyntheticLambda2
            @Override // java.util.function.BiFunction
            public final Object apply(Object obj, Object obj2) {
                return Tstamp.lambda$getNow$2((String) obj, (String) obj2);
            }
        });
        if (now.isPresent()) {
            return now.get();
        }
        return getNow(MagicNames.TSTAMP_NOW, new Function() { // from class: org.apache.tools.ant.taskdefs.Tstamp$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Tstamp.lambda$getNow$3((String) obj);
            }
        }, new BiFunction() { // from class: org.apache.tools.ant.taskdefs.Tstamp$$ExternalSyntheticLambda4
            @Override // java.util.function.BiFunction
            public final Object apply(Object obj, Object obj2) {
                return Tstamp.lambda$getNow$4((String) obj, (String) obj2);
            }
        }).orElseGet(new Supplier() { // from class: org.apache.tools.ant.taskdefs.Tstamp$$ExternalSyntheticLambda5
            @Override // java.util.function.Supplier
            public final Object get() {
                return Tstamp.$r8$lambda$tEtGiFiegEPrGx3TrhGy1LJM4ic();
            }
        });
    }

    static /* synthetic */ String lambda$getNow$2(String str, String str2) {
        return "magic property " + str + " ignored as '" + str2 + "' is not in valid ISO pattern";
    }

    static /* synthetic */ Date lambda$getNow$3(String str) {
        return new Date(Long.parseLong(str) * 1000);
    }

    static /* synthetic */ String lambda$getNow$4(String str, String str2) {
        return "magic property " + str + " ignored as " + str2 + " is not a valid number";
    }

    protected Optional<Date> getNow(String str, Function<String, Date> function, BiFunction<String, String, String> biFunction) {
        String property = getProject().getProperty(str);
        if (property != null && !property.isEmpty()) {
            try {
                return Optional.ofNullable(function.apply(property));
            } catch (Exception unused) {
                log(biFunction.apply(str, property));
            }
        }
        return Optional.empty();
    }

    public class CustomFormat {
        private String country;
        private String language;
        private String pattern;
        private String propertyName;
        private TimeZone timeZone;
        private String variant;
        private int offset = 0;
        private int field = 5;

        public CustomFormat() {
        }

        public void setProperty(String str) {
            this.propertyName = str;
        }

        public void setPattern(String str) {
            this.pattern = str;
        }

        public void setLocale(String str) {
            StringTokenizer stringTokenizer = new StringTokenizer(str, " \t\n\r\f,");
            try {
                this.language = stringTokenizer.nextToken();
                if (stringTokenizer.hasMoreElements()) {
                    this.country = stringTokenizer.nextToken();
                    if (stringTokenizer.hasMoreElements()) {
                        this.variant = stringTokenizer.nextToken();
                        if (stringTokenizer.hasMoreElements()) {
                            throw new BuildException("bad locale format", Tstamp.this.getLocation());
                        }
                        return;
                    }
                    return;
                }
                this.country = "";
            } catch (NoSuchElementException e) {
                throw new BuildException("bad locale format", e, Tstamp.this.getLocation());
            }
        }

        public void setTimezone(String str) {
            this.timeZone = TimeZone.getTimeZone(str);
        }

        public void setOffset(int i) {
            this.offset = i;
        }

        @Deprecated
        public void setUnit(String str) {
            Tstamp.this.log("DEPRECATED - The setUnit(String) method has been deprecated. Use setUnit(Tstamp.Unit) instead.");
            Unit unit = new Unit();
            unit.setValue(str);
            this.field = unit.getCalendarField();
        }

        public void setUnit(Unit unit) {
            this.field = unit.getCalendarField();
        }

        public void execute(Project project, Date date, Location location) {
            SimpleDateFormat simpleDateFormat;
            if (this.propertyName == null) {
                throw new BuildException("property attribute must be provided", location);
            }
            if (this.pattern == null) {
                throw new BuildException("pattern attribute must be provided", location);
            }
            if (this.language == null) {
                simpleDateFormat = new SimpleDateFormat(this.pattern);
            } else if (this.variant == null) {
                simpleDateFormat = new SimpleDateFormat(this.pattern, new Locale(this.language, this.country));
            } else {
                simpleDateFormat = new SimpleDateFormat(this.pattern, new Locale(this.language, this.country, this.variant));
            }
            if (this.offset != 0) {
                Calendar calendar = Calendar.getInstance();
                calendar.setTime(date);
                calendar.add(this.field, this.offset);
                date = calendar.getTime();
            }
            TimeZone timeZone = this.timeZone;
            if (timeZone != null) {
                simpleDateFormat.setTimeZone(timeZone);
            }
            Tstamp.this.setProperty(this.propertyName, simpleDateFormat.format(date));
        }
    }

    public static class Unit extends EnumeratedAttribute {
        private static final String DAY = "day";
        private static final String HOUR = "hour";
        private static final String MILLISECOND = "millisecond";
        private static final String MINUTE = "minute";
        private static final String SECOND = "second";
        private static final String WEEK = "week";
        private Map<String, Integer> calendarFields;
        private static final String MONTH = "month";
        private static final String YEAR = "year";
        private static final String[] UNITS = {"millisecond", "second", "minute", "hour", "day", "week", MONTH, YEAR};

        public Unit() {
            HashMap map = new HashMap();
            this.calendarFields = map;
            map.put("millisecond", 14);
            this.calendarFields.put("second", 13);
            this.calendarFields.put("minute", 12);
            this.calendarFields.put("hour", 11);
            this.calendarFields.put("day", 5);
            this.calendarFields.put("week", 3);
            this.calendarFields.put(MONTH, 2);
            this.calendarFields.put(YEAR, 1);
        }

        public int getCalendarField() {
            return this.calendarFields.get(getValue().toLowerCase(Locale.ENGLISH)).intValue();
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return UNITS;
        }
    }
}
