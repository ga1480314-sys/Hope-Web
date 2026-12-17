package org.apache.tools.ant.types;

import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class CharSet extends EnumeratedAttribute {
    private static final List<String> VALUES = new ArrayList();

    static {
        for (Map.Entry<String, Charset> entry : Charset.availableCharsets().entrySet()) {
            List<String> list = VALUES;
            list.add(entry.getKey());
            list.addAll(entry.getValue().aliases());
        }
    }

    public CharSet() {
    }

    public CharSet(String str) {
        setValue(str);
    }

    public static CharSet getDefault() {
        return new CharSet(Charset.defaultCharset().name());
    }

    public static CharSet getAscii() {
        return new CharSet(StandardCharsets.US_ASCII.name());
    }

    public static CharSet getUtf8() {
        return new CharSet(StandardCharsets.UTF_8.name());
    }

    public boolean equivalent(CharSet charSet) {
        return getCharset().name().equals(charSet.getCharset().name());
    }

    public Charset getCharset() {
        return Charset.forName(getValue());
    }

    @Override // org.apache.tools.ant.types.EnumeratedAttribute
    public String[] getValues() {
        return (String[]) VALUES.toArray(new String[0]);
    }

    @Override // org.apache.tools.ant.types.EnumeratedAttribute
    public final void setValue(String str) {
        if (str != null && !str.isEmpty()) {
            for (String str2 : Arrays.asList(str, str.toLowerCase(), str.toUpperCase())) {
                if (VALUES.contains(str2)) {
                    str = str2;
                    break;
                }
            }
        } else {
            str = Charset.defaultCharset().name();
        }
        super.setValue(str);
    }
}
