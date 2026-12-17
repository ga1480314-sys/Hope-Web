package org.apache.tools.ant.taskdefs.optional.jsp.compilers;

import com.umeng.analytics.pro.bh;
import java.io.File;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Collectors;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.taskdefs.optional.jsp.JspC;
import org.apache.tools.ant.types.CommandlineJava;

/* JADX INFO: loaded from: classes2.dex */
public abstract class DefaultJspCompilerAdapter implements JspCompilerAdapter {
    protected JspC owner;

    @Override // org.apache.tools.ant.taskdefs.optional.jsp.compilers.JspCompilerAdapter
    public boolean implementsOwnDependencyChecking() {
        return false;
    }

    protected void logAndAddFilesToCompile(JspC jspC, Vector<String> vector, final CommandlineJava commandlineJava) {
        jspC.log("Compilation " + commandlineJava.describeJavaCommand(), 3);
        String str = (String) vector.stream().peek(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.jsp.compilers.DefaultJspCompilerAdapter$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                commandlineJava.createArgument().setValue((String) obj);
            }
        }).map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.jsp.compilers.DefaultJspCompilerAdapter$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return String.format("    %s%n", (String) obj);
            }
        }).collect(Collectors.joining(""));
        Object[] objArr = new Object[2];
        objArr[0] = vector.size() != 1 ? bh.aE : "";
        objArr[1] = str;
        jspC.log(String.format("File%s to be compiled:%n%s", objArr), 3);
    }

    @Override // org.apache.tools.ant.taskdefs.optional.jsp.compilers.JspCompilerAdapter
    public void setJspc(JspC jspC) {
        this.owner = jspC;
    }

    public JspC getJspc() {
        return this.owner;
    }

    protected void addArg(CommandlineJava commandlineJava, String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        commandlineJava.createArgument().setValue(str);
    }

    protected void addArg(CommandlineJava commandlineJava, String str, String str2) {
        if (str2 != null) {
            commandlineJava.createArgument().setValue(str);
            commandlineJava.createArgument().setValue(str2);
        }
    }

    protected void addArg(CommandlineJava commandlineJava, String str, File file) {
        if (file != null) {
            commandlineJava.createArgument().setValue(str);
            commandlineJava.createArgument().setFile(file);
        }
    }

    public Project getProject() {
        return getJspc().getProject();
    }
}
