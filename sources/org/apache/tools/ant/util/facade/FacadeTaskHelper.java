package org.apache.tools.ant.util.facade;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.Path;

/* JADX INFO: loaded from: classes2.dex */
public class FacadeTaskHelper {
    private List<ImplementationSpecificArgument> args;
    private String defaultValue;
    private Path implementationClasspath;
    private String magicValue;
    private String userChoice;

    public FacadeTaskHelper(String str) {
        this(str, null);
    }

    public FacadeTaskHelper(String str, String str2) {
        this.args = new ArrayList();
        this.defaultValue = str;
        this.magicValue = str2;
    }

    public void setMagicValue(String str) {
        this.magicValue = str;
    }

    public void setImplementation(String str) {
        this.userChoice = str;
    }

    public String getImplementation() {
        String str = this.userChoice;
        if (str != null) {
            return str;
        }
        String str2 = this.magicValue;
        return str2 != null ? str2 : this.defaultValue;
    }

    public String getExplicitChoice() {
        return this.userChoice;
    }

    public void addImplementationArgument(ImplementationSpecificArgument implementationSpecificArgument) {
        this.args.add(implementationSpecificArgument);
    }

    public String[] getArgs() {
        final String implementation = getImplementation();
        return (String[]) this.args.stream().map(new Function() { // from class: org.apache.tools.ant.util.facade.FacadeTaskHelper$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ImplementationSpecificArgument) obj).getParts(implementation);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.util.facade.FacadeTaskHelper$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((String[]) obj);
            }
        }).flatMap(new Function() { // from class: org.apache.tools.ant.util.facade.FacadeTaskHelper$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Stream.of((Object[]) obj);
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.util.facade.FacadeTaskHelper$$ExternalSyntheticLambda3
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return FacadeTaskHelper.lambda$getArgs$1(i);
            }
        });
    }

    static /* synthetic */ String[] lambda$getArgs$1(int i) {
        return new String[i];
    }

    public boolean hasBeenSet() {
        return (this.userChoice == null && this.magicValue == null) ? false : true;
    }

    public Path getImplementationClasspath(Project project) {
        if (this.implementationClasspath == null) {
            this.implementationClasspath = new Path(project);
        }
        return this.implementationClasspath;
    }
}
