package org.apache.tools.ant.property;

import java.text.ParsePosition;
import java.util.Collection;
import java.util.Objects;
import java.util.function.Function;
import java.util.function.Predicate;
import org.apache.tools.ant.Project;

/* JADX INFO: loaded from: classes2.dex */
public class ParseProperties implements ParseNextProperty {
    private final Collection<PropertyExpander> expanders;
    private final GetProperty getProperty;
    private final Project project;

    public ParseProperties(Project project, Collection<PropertyExpander> collection, GetProperty getProperty) {
        this.project = project;
        this.expanders = collection;
        this.getProperty = getProperty;
    }

    @Override // org.apache.tools.ant.property.ParseNextProperty
    public Project getProject() {
        return this.project;
    }

    public Object parseProperties(String str) {
        if (str == null || str.isEmpty()) {
            return str;
        }
        int length = str.length();
        ParsePosition parsePosition = new ParsePosition(0);
        Object nextProperty = parseNextProperty(str, parsePosition);
        if (nextProperty != null && parsePosition.getIndex() >= length) {
            return nextProperty;
        }
        StringBuilder sb = new StringBuilder(length * 2);
        if (nextProperty == null) {
            sb.append(str.charAt(parsePosition.getIndex()));
            parsePosition.setIndex(parsePosition.getIndex() + 1);
        } else {
            sb.append(nextProperty);
        }
        while (parsePosition.getIndex() < length) {
            Object nextProperty2 = parseNextProperty(str, parsePosition);
            if (nextProperty2 == null) {
                sb.append(str.charAt(parsePosition.getIndex()));
                parsePosition.setIndex(parsePosition.getIndex() + 1);
            } else {
                sb.append(nextProperty2);
            }
        }
        return sb.toString();
    }

    public boolean containsProperties(String str) {
        if (str == null) {
            return false;
        }
        int length = str.length();
        ParsePosition parsePosition = new ParsePosition(0);
        while (parsePosition.getIndex() < length) {
            if (parsePropertyName(str, parsePosition) != null) {
                return true;
            }
            parsePosition.setIndex(parsePosition.getIndex() + 1);
        }
        return false;
    }

    @Override // org.apache.tools.ant.property.ParseNextProperty
    public Object parseNextProperty(String str, ParsePosition parsePosition) {
        String propertyName;
        int index = parsePosition.getIndex();
        if (index > str.length() || (propertyName = parsePropertyName(str, parsePosition)) == null) {
            return null;
        }
        Object property = getProperty(propertyName);
        if (property != null) {
            return property;
        }
        Project project = this.project;
        if (project != null) {
            project.log("Property \"" + propertyName + "\" has not been set", 3);
        }
        return str.substring(index, parsePosition.getIndex());
    }

    private String parsePropertyName(final String str, final ParsePosition parsePosition) {
        return (String) this.expanders.stream().map(new Function() { // from class: org.apache.tools.ant.property.ParseProperties$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return this.f$0.m2058lambda$parsePropertyName$0$orgapachetoolsantpropertyParseProperties(str, parsePosition, (PropertyExpander) obj);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.property.ParseProperties$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((String) obj);
            }
        }).findFirst().orElse(null);
    }

    /* JADX INFO: renamed from: lambda$parsePropertyName$0$org-apache-tools-ant-property-ParseProperties, reason: not valid java name */
    /* synthetic */ String m2058lambda$parsePropertyName$0$orgapachetoolsantpropertyParseProperties(String str, ParsePosition parsePosition, PropertyExpander propertyExpander) {
        return propertyExpander.parsePropertyName(str, parsePosition, this);
    }

    private Object getProperty(String str) {
        return this.getProperty.getProperty(str);
    }
}
