package org.apache.tools.ant.filters;

import java.io.IOException;
import java.io.Reader;
import java.util.Vector;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.Parameter;

/* JADX INFO: loaded from: classes2.dex */
public final class LineContains extends BaseParamFilterReader implements ChainableReader {
    private static final String CONTAINS_KEY = "contains";
    private static final String NEGATE_KEY = "negate";
    private Vector<String> contains;
    private String line;
    private boolean matchAny;
    private boolean negate;

    public LineContains() {
        this.contains = new Vector<>();
        this.line = null;
        this.negate = false;
        this.matchAny = false;
    }

    public LineContains(Reader reader) {
        super(reader);
        this.contains = new Vector<>();
        this.line = null;
        this.negate = false;
        this.matchAny = false;
    }

    @Override // java.io.FilterReader, java.io.Reader
    public int read() throws IOException {
        boolean zContains;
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
        int size = this.contains.size();
        do {
            this.line = readLine();
            if (this.line == null) {
                break;
            }
            zContains = true;
            for (int i = 0; i < size; i++) {
                zContains = this.line.contains(this.contains.elementAt(i));
                if (!zContains) {
                    if (!this.matchAny) {
                        break;
                    }
                } else {
                    if (this.matchAny) {
                        break;
                    }
                }
            }
        } while (!(isNegated() ^ zContains));
        if (this.line != null) {
            return read();
        }
        return -1;
    }

    public void addConfiguredContains(Contains contains) {
        this.contains.addElement(contains.getValue());
    }

    public void setNegate(boolean z) {
        this.negate = z;
    }

    public boolean isNegated() {
        return this.negate;
    }

    public void setMatchAny(boolean z) {
        this.matchAny = z;
    }

    public boolean isMatchAny() {
        return this.matchAny;
    }

    private void setContains(Vector<String> vector) {
        this.contains = vector;
    }

    private Vector<String> getContains() {
        return this.contains;
    }

    @Override // org.apache.tools.ant.filters.ChainableReader
    public Reader chain(Reader reader) {
        LineContains lineContains = new LineContains(reader);
        lineContains.setContains(getContains());
        lineContains.setNegate(isNegated());
        lineContains.setMatchAny(isMatchAny());
        return lineContains;
    }

    private void initialize() {
        Parameter[] parameters = getParameters();
        if (parameters != null) {
            for (Parameter parameter : parameters) {
                if (CONTAINS_KEY.equals(parameter.getType())) {
                    this.contains.addElement(parameter.getValue());
                } else if ("negate".equals(parameter.getType())) {
                    setNegate(Project.toBoolean(parameter.getValue()));
                }
            }
        }
    }

    public static class Contains {
        private String value;

        public final void setValue(String str) {
            this.value = str;
        }

        public final String getValue() {
            return this.value;
        }
    }
}
