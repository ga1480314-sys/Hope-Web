package org.apache.tools.ant.taskdefs.optional.native2ascii;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Iterator;
import java.util.function.UnaryOperator;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.optional.Native2Ascii;
import org.apache.tools.ant.util.Native2AsciiUtils;

/* JADX INFO: loaded from: classes2.dex */
public class BuiltinNative2Ascii implements Native2AsciiAdapter {
    static final String IMPLEMENTATION_NAME = "builtin";

    @Override // org.apache.tools.ant.taskdefs.optional.native2ascii.Native2AsciiAdapter
    public final boolean convert(Native2Ascii native2Ascii, File file, File file2) throws BuildException {
        UnaryOperator<String> unaryOperator;
        boolean reverse = native2Ascii.getReverse();
        String encoding = native2Ascii.getEncoding();
        try {
            BufferedReader reader = getReader(file, encoding, reverse);
            try {
                Writer writer = getWriter(file2, encoding, reverse);
                try {
                    if (reverse) {
                        unaryOperator = new UnaryOperator() { // from class: org.apache.tools.ant.taskdefs.optional.native2ascii.BuiltinNative2Ascii$$ExternalSyntheticLambda0
                            @Override // java.util.function.Function
                            public final Object apply(Object obj) {
                                return Native2AsciiUtils.ascii2native((String) obj);
                            }
                        };
                    } else {
                        unaryOperator = new UnaryOperator() { // from class: org.apache.tools.ant.taskdefs.optional.native2ascii.BuiltinNative2Ascii$$ExternalSyntheticLambda1
                            @Override // java.util.function.Function
                            public final Object apply(Object obj) {
                                return Native2AsciiUtils.native2ascii((String) obj);
                            }
                        };
                    }
                    translate(reader, writer, unaryOperator);
                    if (writer != null) {
                        writer.close();
                    }
                    if (reader == null) {
                        return true;
                    }
                    reader.close();
                    return true;
                } catch (Throwable th) {
                    if (writer != null) {
                        try {
                            writer.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (reader != null) {
                    try {
                        reader.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        } catch (IOException e) {
            throw new BuildException("Exception trying to translate data", e);
        }
    }

    private BufferedReader getReader(File file, String str, boolean z) throws IOException {
        if (z || str == null) {
            return new BufferedReader(new FileReader(file));
        }
        return new BufferedReader(new InputStreamReader(Files.newInputStream(file.toPath(), new OpenOption[0]), str));
    }

    private Writer getWriter(File file, String str, boolean z) throws IOException {
        if (!z) {
            str = "ASCII";
        }
        if (str == null) {
            return new BufferedWriter(new FileWriter(file));
        }
        return new BufferedWriter(new OutputStreamWriter(Files.newOutputStream(file.toPath(), new OpenOption[0]), str));
    }

    private void translate(final BufferedReader bufferedReader, Writer writer, final UnaryOperator<String> unaryOperator) throws IOException {
        Iterator it = new Iterable() { // from class: org.apache.tools.ant.taskdefs.optional.native2ascii.BuiltinNative2Ascii$$ExternalSyntheticLambda2
            @Override // java.lang.Iterable
            public final Iterator iterator() {
                return bufferedReader.lines().map(unaryOperator).iterator();
            }
        }.iterator();
        while (it.hasNext()) {
            writer.write(String.format("%s%n", (String) it.next()));
        }
    }
}
