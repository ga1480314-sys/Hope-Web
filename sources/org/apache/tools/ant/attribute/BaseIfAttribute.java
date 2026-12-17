package org.apache.tools.ant.attribute;

import java.util.Map;
import java.util.function.BinaryOperator;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.stream.Collectors;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.UnknownElement;

/* JADX INFO: loaded from: classes2.dex */
public abstract class BaseIfAttribute extends ProjectComponent implements EnableAttribute {
    private boolean positive = true;

    static /* synthetic */ String lambda$getParams$3(String str, String str2) {
        return str2;
    }

    protected void setPositive(boolean z) {
        this.positive = z;
    }

    protected boolean isPositive() {
        return this.positive;
    }

    protected boolean convertResult(boolean z) {
        return this.positive == z;
    }

    protected Map<String, String> getParams(final UnknownElement unknownElement) {
        return (Map) unknownElement.getWrapper().getAttributeMap().entrySet().stream().filter(new Predicate() { // from class: org.apache.tools.ant.attribute.BaseIfAttribute$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((String) ((Map.Entry) obj).getKey()).startsWith("ant-attribute:param");
            }
        }).collect(Collectors.toMap(new Function() { // from class: org.apache.tools.ant.attribute.BaseIfAttribute$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                Map.Entry entry = (Map.Entry) obj;
                return ((String) entry.getKey()).substring(((String) entry.getKey()).lastIndexOf(58) + 1);
            }
        }, new Function() { // from class: org.apache.tools.ant.attribute.BaseIfAttribute$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return unknownElement.getProject().replaceProperties((String) ((Map.Entry) obj).getValue());
            }
        }, new BinaryOperator() { // from class: org.apache.tools.ant.attribute.BaseIfAttribute$$ExternalSyntheticLambda3
            @Override // java.util.function.BiFunction
            public final Object apply(Object obj, Object obj2) {
                return BaseIfAttribute.lambda$getParams$3((String) obj, (String) obj2);
            }
        }));
    }
}
