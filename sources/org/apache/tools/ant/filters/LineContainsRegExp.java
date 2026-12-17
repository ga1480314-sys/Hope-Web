package org.apache.tools.ant.filters;

import java.io.IOException;
import java.io.Reader;
import java.util.Iterator;
import java.util.Vector;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.Parameter;
import org.apache.tools.ant.types.RegularExpression;
import org.apache.tools.ant.util.regexp.RegexpUtil;

/* JADX INFO: loaded from: classes2.dex */
public final class LineContainsRegExp extends BaseParamFilterReader implements ChainableReader {
    private static final String CS_KEY = "casesensitive";
    private static final String NEGATE_KEY = "negate";
    private static final String REGEXP_KEY = "regexp";
    private String line;
    private boolean negate;
    private int regexpOptions;
    private Vector<RegularExpression> regexps;

    public LineContainsRegExp() {
        this.regexps = new Vector<>();
        this.line = null;
        this.negate = false;
        this.regexpOptions = 0;
    }

    public LineContainsRegExp(Reader reader) {
        super(reader);
        this.regexps = new Vector<>();
        this.line = null;
        this.negate = false;
        this.regexpOptions = 0;
    }

    @Override // java.io.FilterReader, java.io.Reader
    public int read() throws IOException {
        boolean z;
        if (!getInitialized()) {
            initialize();
            setInitialized(true);
        }
        String str = this.line;
        if (str != null) {
            char cCharAt = str.charAt(0);
            if (this.line.length() == 1) {
                this.line = null;
                return cCharAt;
            }
            this.line = this.line.substring(1);
            return cCharAt;
        }
        do {
            this.line = readLine();
            if (this.line == null) {
                break;
            }
            Iterator<RegularExpression> it = this.regexps.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z = true;
                    break;
                }
                if (!it.next().getRegexp(getProject()).matches(this.line, this.regexpOptions)) {
                    z = false;
                    break;
                }
            }
        } while (!(z ^ isNegated()));
        if (this.line != null) {
            return read();
        }
        return -1;
    }

    public void addConfiguredRegexp(RegularExpression regularExpression) {
        this.regexps.addElement(regularExpression);
    }

    private void setRegexps(Vector<RegularExpression> vector) {
        this.regexps = vector;
    }

    private Vector<RegularExpression> getRegexps() {
        return this.regexps;
    }

    @Override // org.apache.tools.ant.filters.ChainableReader
    public Reader chain(Reader reader) {
        LineContainsRegExp lineContainsRegExp = new LineContainsRegExp(reader);
        lineContainsRegExp.setRegexps(getRegexps());
        lineContainsRegExp.setNegate(isNegated());
        lineContainsRegExp.setCaseSensitive(!RegexpUtil.hasFlag(this.regexpOptions, 256));
        return lineContainsRegExp;
    }

    public void setNegate(boolean z) {
        this.negate = z;
    }

    public void setCaseSensitive(boolean z) {
        this.regexpOptions = RegexpUtil.asOptions(z);
    }

    public boolean isNegated() {
        return this.negate;
    }

    public void setRegexp(String str) {
        RegularExpression regularExpression = new RegularExpression();
        regularExpression.setPattern(str);
        this.regexps.addElement(regularExpression);
    }

    private void initialize() {
        Parameter[] parameters = getParameters();
        if (parameters != null) {
            for (Parameter parameter : parameters) {
                if ("regexp".equals(parameter.getType())) {
                    setRegexp(parameter.getValue());
                } else if ("negate".equals(parameter.getType())) {
                    setNegate(Project.toBoolean(parameter.getValue()));
                } else if ("casesensitive".equals(parameter.getType())) {
                    setCaseSensitive(Project.toBoolean(parameter.getValue()));
                }
            }
        }
    }
}
