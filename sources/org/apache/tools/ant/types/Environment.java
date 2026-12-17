package org.apache.tools.ant.types;

import java.io.File;
import java.util.Vector;
import java.util.function.Function;
import java.util.function.IntFunction;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class Environment {
    protected Vector<Variable> variables = new Vector<>();

    public static class Variable {
        private String key;
        private String value;

        public void setKey(String str) {
            this.key = str;
        }

        public void setValue(String str) {
            this.value = str;
        }

        public String getKey() {
            return this.key;
        }

        public String getValue() {
            return this.value;
        }

        public void setPath(Path path) {
            this.value = path.toString();
        }

        public void setFile(File file) {
            this.value = file.getAbsolutePath();
        }

        public String getContent() throws BuildException {
            validate();
            return this.key.trim() + "=" + this.value.trim();
        }

        public void validate() {
            if (this.key == null || this.value == null) {
                throw new BuildException("key and value must be specified for environment variables.");
            }
        }
    }

    public void addVariable(Variable variable) {
        this.variables.addElement(variable);
    }

    public String[] getVariables() throws BuildException {
        if (this.variables.isEmpty()) {
            return null;
        }
        return (String[]) this.variables.stream().map(new Function() { // from class: org.apache.tools.ant.types.Environment$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Environment.Variable) obj).getContent();
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.types.Environment$$ExternalSyntheticLambda1
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return Environment.lambda$getVariables$0(i);
            }
        });
    }

    static /* synthetic */ String[] lambda$getVariables$0(int i) {
        return new String[i];
    }

    public Vector<Variable> getVariablesVector() {
        return this.variables;
    }
}
