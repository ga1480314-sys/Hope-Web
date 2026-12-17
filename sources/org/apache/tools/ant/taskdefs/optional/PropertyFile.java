package org.apache.tools.ant.taskdefs.optional;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.text.DecimalFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;
import java.util.Vector;
import java.util.function.Consumer;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.LayoutPreservingProperties;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes2.dex */
public class PropertyFile extends Task {
    private String comment;
    private Vector<Entry> entries = new Vector<>();
    private Properties properties;
    private File propertyfile;
    private boolean useJDKProperties;

    private boolean checkParam(File file) {
        return file != null;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        checkParameters();
        readFile();
        executeOperation();
        writeFile();
    }

    public Entry createEntry() {
        Entry entry = new Entry();
        this.entries.addElement(entry);
        return entry;
    }

    private void executeOperation() throws BuildException {
        this.entries.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.PropertyFile$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m2099lambda$executeOperation$0$orgapachetoolsanttaskdefsoptionalPropertyFile((PropertyFile.Entry) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$executeOperation$0$org-apache-tools-ant-taskdefs-optional-PropertyFile, reason: not valid java name */
    /* synthetic */ void m2099lambda$executeOperation$0$orgapachetoolsanttaskdefsoptionalPropertyFile(Entry entry) {
        entry.executeOn(this.properties);
    }

    private void readFile() throws BuildException {
        if (this.useJDKProperties) {
            this.properties = new Properties();
        } else {
            this.properties = new LayoutPreservingProperties();
        }
        try {
            if (this.propertyfile.exists()) {
                log("Updating property file: " + this.propertyfile.getAbsolutePath());
                InputStream inputStreamNewInputStream = Files.newInputStream(this.propertyfile.toPath(), new OpenOption[0]);
                try {
                    BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStreamNewInputStream);
                    try {
                        this.properties.load(bufferedInputStream);
                        bufferedInputStream.close();
                        if (inputStreamNewInputStream != null) {
                            inputStreamNewInputStream.close();
                            return;
                        }
                        return;
                    } catch (Throwable th) {
                        try {
                            bufferedInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (Throwable th3) {
                    if (inputStreamNewInputStream != null) {
                        try {
                            inputStreamNewInputStream.close();
                        } catch (Throwable th4) {
                            th3.addSuppressed(th4);
                        }
                    }
                    throw th3;
                }
            }
            log("Creating new property file: " + this.propertyfile.getAbsolutePath());
            OutputStream outputStreamNewOutputStream = Files.newOutputStream(this.propertyfile.toPath(), new OpenOption[0]);
            try {
                outputStreamNewOutputStream.flush();
                if (outputStreamNewOutputStream != null) {
                    outputStreamNewOutputStream.close();
                    return;
                }
                return;
            } catch (Throwable th5) {
                if (outputStreamNewOutputStream != null) {
                    try {
                        outputStreamNewOutputStream.close();
                    } catch (Throwable th6) {
                        th5.addSuppressed(th6);
                    }
                }
                throw th5;
            }
        } catch (IOException e) {
            throw new BuildException(e.toString());
        }
        throw new BuildException(e.toString());
    }

    private void checkParameters() throws BuildException {
        if (!checkParam(this.propertyfile)) {
            throw new BuildException("file token must not be null.", getLocation());
        }
    }

    public void setFile(File file) {
        this.propertyfile = file;
    }

    public void setComment(String str) {
        this.comment = str;
    }

    public void setJDKProperties(boolean z) {
        this.useJDKProperties = z;
    }

    private void writeFile() throws BuildException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            this.properties.store(byteArrayOutputStream, this.comment);
            try {
                OutputStream outputStreamNewOutputStream = Files.newOutputStream(this.propertyfile.toPath(), new OpenOption[0]);
                try {
                    outputStreamNewOutputStream.write(byteArrayOutputStream.toByteArray());
                    if (outputStreamNewOutputStream != null) {
                        outputStreamNewOutputStream.close();
                    }
                } catch (Throwable th) {
                    if (outputStreamNewOutputStream != null) {
                        try {
                            outputStreamNewOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (IOException e) {
                try {
                    FileUtils.getFileUtils().tryHardToDelete(this.propertyfile);
                    throw e;
                } catch (IOException e2) {
                    throw new BuildException(e2, getLocation());
                }
            }
        } catch (IOException e3) {
            throw new BuildException(e3, getLocation());
        }
    }

    public static class Entry {
        private static final String DEFAULT_DATE_VALUE = "now";
        private static final int DEFAULT_INT_VALUE = 0;
        private static final String DEFAULT_STRING_VALUE = "";
        private String key = null;
        private int type = 2;
        private int operation = 2;
        private String value = null;
        private String defaultValue = null;
        private String newValue = null;
        private String pattern = null;
        private int field = 5;

        public void setKey(String str) {
            this.key = str;
        }

        public void setValue(String str) {
            this.value = str;
        }

        public void setOperation(Operation operation) {
            this.operation = Operation.toOperation(operation.getValue());
        }

        public void setType(Type type) {
            this.type = Type.toType(type.getValue());
        }

        public void setDefault(String str) {
            this.defaultValue = str;
        }

        public void setPattern(String str) {
            this.pattern = str;
        }

        public void setUnit(Unit unit) {
            this.field = unit.getCalendarField();
        }

        protected void executeOn(Properties properties) throws BuildException {
            checkParameters();
            if (this.operation == 3) {
                properties.remove(this.key);
                return;
            }
            String str = (String) properties.get(this.key);
            try {
                int i = this.type;
                if (i == 0) {
                    executeInteger(str);
                } else if (i == 1) {
                    executeDate(str);
                } else if (i == 2) {
                    executeString(str);
                } else {
                    throw new BuildException("Unknown operation type: %d", Integer.valueOf(this.type));
                }
            } catch (NullPointerException e) {
                e.printStackTrace();
            }
            if (this.newValue == null) {
                this.newValue = "";
            }
            properties.put(this.key, this.newValue);
        }

        private void executeDate(String str) throws BuildException {
            Calendar calendar = Calendar.getInstance();
            if (this.pattern == null) {
                this.pattern = "yyyy/MM/dd HH:mm";
            }
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat(this.pattern);
            String currentValue = getCurrentValue(str);
            if (currentValue == null) {
                currentValue = DEFAULT_DATE_VALUE;
            }
            if (DEFAULT_DATE_VALUE.equals(currentValue)) {
                calendar.setTime(new Date());
            } else {
                try {
                    calendar.setTime(simpleDateFormat.parse(currentValue));
                } catch (ParseException unused) {
                }
            }
            if (this.operation != 2) {
                try {
                    int i = Integer.parseInt(this.value);
                    if (this.operation == 1) {
                        i *= -1;
                    }
                    calendar.add(this.field, i);
                } catch (NumberFormatException unused2) {
                    throw new BuildException("Value not an integer on " + this.key);
                }
            }
            this.newValue = simpleDateFormat.format(calendar.getTime());
        }

        private void executeInteger(String str) throws BuildException {
            int iIntValue;
            int iIntValue2;
            DecimalFormat decimalFormat = this.pattern != null ? new DecimalFormat(this.pattern) : new DecimalFormat();
            int i = 0;
            try {
                String currentValue = getCurrentValue(str);
                iIntValue = currentValue != null ? decimalFormat.parse(currentValue).intValue() : 0;
            } catch (NumberFormatException | ParseException unused) {
            }
            if (this.operation == 2) {
                i = iIntValue;
            } else {
                String str2 = this.value;
                if (str2 != null) {
                    try {
                        iIntValue2 = decimalFormat.parse(str2).intValue();
                    } catch (NumberFormatException | ParseException unused2) {
                        iIntValue2 = 1;
                    }
                } else {
                    iIntValue2 = 1;
                }
                int i2 = this.operation;
                if (i2 == 0) {
                    i = iIntValue + iIntValue2;
                } else if (i2 == 1) {
                    i = iIntValue - iIntValue2;
                }
            }
            this.newValue = decimalFormat.format(i);
        }

        private void executeString(String str) throws BuildException {
            String currentValue = getCurrentValue(str);
            String str2 = "";
            if (currentValue == null) {
                currentValue = "";
            }
            int i = this.operation;
            if (i == 2) {
                str2 = currentValue;
            } else if (i == 0) {
                str2 = currentValue + this.value;
            }
            this.newValue = str2;
        }

        private void checkParameters() throws BuildException {
            int i = this.type;
            if (i == 2 && this.operation == 1) {
                throw new BuildException("- is not supported for string properties (key:" + this.key + ")");
            }
            if (this.value == null && this.defaultValue == null && this.operation != 3) {
                throw new BuildException("\"value\" and/or \"default\" attribute must be specified (key: %s)", this.key);
            }
            if (this.key == null) {
                throw new BuildException("key is mandatory");
            }
            if (i == 2 && this.pattern != null) {
                throw new BuildException("pattern is not supported for string properties (key: %s)", this.key);
            }
        }

        private String getCurrentValue(String str) {
            String str2;
            String str3;
            if (this.operation != 2) {
                if (str == null) {
                    str = this.defaultValue;
                }
                return str;
            }
            String str4 = this.value;
            String str5 = (str4 == null || this.defaultValue != null) ? null : str4;
            if (str4 == null && this.defaultValue != null && str != null) {
                str5 = str;
            }
            if (str4 == null && (str3 = this.defaultValue) != null && str == null) {
                str5 = str3;
            }
            if (str4 != null && this.defaultValue != null && str != null) {
                str5 = str4;
            }
            return (str4 == null || (str2 = this.defaultValue) == null || str != null) ? str5 : str2;
        }

        public static class Operation extends EnumeratedAttribute {
            public static final int DECREMENT_OPER = 1;
            public static final int DELETE_OPER = 3;
            public static final int EQUALS_OPER = 2;
            public static final int INCREMENT_OPER = 0;

            @Override // org.apache.tools.ant.types.EnumeratedAttribute
            public String[] getValues() {
                return new String[]{Marker.ANY_NON_NULL_MARKER, "-", "=", "del"};
            }

            public static int toOperation(String str) {
                if (Marker.ANY_NON_NULL_MARKER.equals(str)) {
                    return 0;
                }
                if ("-".equals(str)) {
                    return 1;
                }
                return "del".equals(str) ? 3 : 2;
            }
        }

        public static class Type extends EnumeratedAttribute {
            public static final int DATE_TYPE = 1;
            public static final int INTEGER_TYPE = 0;
            public static final int STRING_TYPE = 2;

            @Override // org.apache.tools.ant.types.EnumeratedAttribute
            public String[] getValues() {
                return new String[]{"int", "date", "string"};
            }

            public static int toType(String str) {
                if ("int".equals(str)) {
                    return 0;
                }
                return "date".equals(str) ? 1 : 2;
            }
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
            return this.calendarFields.get(getValue().toLowerCase()).intValue();
        }

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return UNITS;
        }
    }
}
