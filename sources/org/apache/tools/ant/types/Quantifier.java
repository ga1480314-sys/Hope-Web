package org.apache.tools.ant.types;

import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.Supplier;
import java.util.stream.Stream;
import org.apache.commons.codec.language.bm.Languages;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class Quantifier extends EnumeratedAttribute {
    private static final String[] VALUES = (String[]) Stream.of((Object[]) Predicate.values()).map(new Function() { // from class: org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda0
        @Override // java.util.function.Function
        public final Object apply(Object obj) {
            return ((Quantifier.Predicate) obj).getNames();
        }
    }).flatMap(new Function() { // from class: org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda1
        @Override // java.util.function.Function
        public final Object apply(Object obj) {
            return ((Set) obj).stream();
        }
    }).toArray(new IntFunction() { // from class: org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda2
        @Override // java.util.function.IntFunction
        public final Object apply(int i) {
            return Quantifier.lambda$static$0(i);
        }
    });
    public static final Quantifier ALL = new Quantifier(Predicate.ALL);
    public static final Quantifier ANY = new Quantifier(Predicate.ANY);
    public static final Quantifier ONE = new Quantifier(Predicate.ONE);
    public static final Quantifier MAJORITY = new Quantifier(Predicate.MAJORITY);
    public static final Quantifier NONE = new Quantifier(Predicate.NONE);

    static /* synthetic */ String[] lambda$static$0(int i) {
        return new String[i];
    }

    /* JADX INFO: Access modifiers changed from: private */
    enum Predicate {
        ALL("all", "each", "every") { // from class: org.apache.tools.ant.types.Quantifier.Predicate.1
            @Override // org.apache.tools.ant.types.Quantifier.Predicate
            boolean eval(int i, int i2) {
                return i2 == 0;
            }
        },
        ANY(Languages.ANY, "some") { // from class: org.apache.tools.ant.types.Quantifier.Predicate.2
            @Override // org.apache.tools.ant.types.Quantifier.Predicate
            boolean eval(int i, int i2) {
                return i > 0;
            }
        },
        ONE("one", new String[0]) { // from class: org.apache.tools.ant.types.Quantifier.Predicate.3
            @Override // org.apache.tools.ant.types.Quantifier.Predicate
            boolean eval(int i, int i2) {
                return i == 1;
            }
        },
        MAJORITY("majority", "most") { // from class: org.apache.tools.ant.types.Quantifier.Predicate.4
            @Override // org.apache.tools.ant.types.Quantifier.Predicate
            boolean eval(int i, int i2) {
                return i > i2;
            }
        },
        NONE("none", new String[0]) { // from class: org.apache.tools.ant.types.Quantifier.Predicate.5
            @Override // org.apache.tools.ant.types.Quantifier.Predicate
            boolean eval(int i, int i2) {
                return i == 0;
            }
        };

        final Set<String> names;

        abstract boolean eval(int i, int i2);

        static Predicate get(final String str) {
            return (Predicate) Stream.of((Object[]) values()).filter(new java.util.function.Predicate() { // from class: org.apache.tools.ant.types.Quantifier$Predicate$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((Quantifier.Predicate) obj).names.contains(str);
                }
            }).findFirst().orElseThrow(new Supplier() { // from class: org.apache.tools.ant.types.Quantifier$Predicate$$ExternalSyntheticLambda1
                @Override // java.util.function.Supplier
                public final Object get() {
                    return Quantifier.Predicate.lambda$get$1(str);
                }
            });
        }

        static /* synthetic */ IllegalArgumentException lambda$get$1(String str) {
            return new IllegalArgumentException(str);
        }

        Predicate(String str, String... strArr) {
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            linkedHashSet.add(str);
            Collections.addAll(linkedHashSet, strArr);
            this.names = Collections.unmodifiableSet(linkedHashSet);
        }

        Set<String> getNames() {
            return this.names;
        }
    }

    public Quantifier() {
    }

    public Quantifier(String str) {
        setValue(str);
    }

    private Quantifier(Predicate predicate) {
        setValue(predicate.getNames().iterator().next());
    }

    @Override // org.apache.tools.ant.types.EnumeratedAttribute
    public String[] getValues() {
        return VALUES;
    }

    public boolean evaluate(boolean[] zArr) {
        int i = 0;
        for (boolean z : zArr) {
            if (z) {
                i++;
            }
        }
        return evaluate(i, zArr.length - i);
    }

    public boolean evaluate(int i, int i2) {
        int index = getIndex();
        if (index == -1) {
            throw new BuildException("Quantifier value not set.");
        }
        return Predicate.get(VALUES[index]).eval(i, i2);
    }
}
