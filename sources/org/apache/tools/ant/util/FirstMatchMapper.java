package org.apache.tools.ant.util;

import java.util.Objects;
import java.util.function.Function;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes2.dex */
public class FirstMatchMapper extends ContainerMapper {
    @Override // org.apache.tools.ant.util.FileNameMapper
    public String[] mapFileName(final String str) {
        return (String[]) getMappers().stream().filter(new Predicate() { // from class: org.apache.tools.ant.util.FirstMatchMapper$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((FileNameMapper) obj);
            }
        }).map(new Function() { // from class: org.apache.tools.ant.util.FirstMatchMapper$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((FileNameMapper) obj).mapFileName(str);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.util.FirstMatchMapper$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((String[]) obj);
            }
        }).findFirst().orElse(null);
    }
}
