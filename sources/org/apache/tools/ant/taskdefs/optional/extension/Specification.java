package org.apache.tools.ant.taskdefs.optional.extension;

import java.text.ParseException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.jar.Attributes;
import java.util.jar.Manifest;
import java.util.stream.Stream;

/* JADX INFO: loaded from: classes2.dex */
public final class Specification {
    private static final String MISSING = "Missing ";
    private String implementationTitle;
    private String implementationVendor;
    private String implementationVersion;
    private String[] sections;
    private String specificationTitle;
    private String specificationVendor;
    private org.apache.tools.ant.util.DeweyDecimal specificationVersion;
    public static final Attributes.Name SPECIFICATION_TITLE = Attributes.Name.SPECIFICATION_TITLE;
    public static final Attributes.Name SPECIFICATION_VERSION = Attributes.Name.SPECIFICATION_VERSION;
    public static final Attributes.Name SPECIFICATION_VENDOR = Attributes.Name.SPECIFICATION_VENDOR;
    public static final Attributes.Name IMPLEMENTATION_TITLE = Attributes.Name.IMPLEMENTATION_TITLE;
    public static final Attributes.Name IMPLEMENTATION_VERSION = Attributes.Name.IMPLEMENTATION_VERSION;
    public static final Attributes.Name IMPLEMENTATION_VENDOR = Attributes.Name.IMPLEMENTATION_VENDOR;
    public static final Compatibility COMPATIBLE = new Compatibility("COMPATIBLE");
    public static final Compatibility REQUIRE_SPECIFICATION_UPGRADE = new Compatibility("REQUIRE_SPECIFICATION_UPGRADE");
    public static final Compatibility REQUIRE_VENDOR_SWITCH = new Compatibility("REQUIRE_VENDOR_SWITCH");
    public static final Compatibility REQUIRE_IMPLEMENTATION_CHANGE = new Compatibility("REQUIRE_IMPLEMENTATION_CHANGE");
    public static final Compatibility INCOMPATIBLE = new Compatibility("INCOMPATIBLE");

    public static Specification[] getSpecifications(Manifest manifest) throws ParseException {
        if (manifest == null) {
            return new Specification[0];
        }
        final ArrayList arrayList = new ArrayList();
        for (Map.Entry<String, Attributes> entry : manifest.getEntries().entrySet()) {
            Optional optionalOfNullable = Optional.ofNullable(getSpecification(entry.getKey(), entry.getValue()));
            Objects.requireNonNull(arrayList);
            optionalOfNullable.ifPresent(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.extension.Specification$$ExternalSyntheticLambda2
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    arrayList.add((Specification) obj);
                }
            });
        }
        return (Specification[]) removeDuplicates(arrayList).toArray(new Specification[0]);
    }

    public Specification(String str, String str2, String str3, String str4, String str5, String str6) {
        this(str, str2, str3, str4, str5, str6, null);
    }

    public Specification(String str, String str2, String str3, String str4, String str5, String str6, String[] strArr) {
        this.specificationTitle = str;
        this.specificationVendor = str3;
        if (str2 != null) {
            try {
                this.specificationVersion = new org.apache.tools.ant.util.DeweyDecimal(str2);
            } catch (NumberFormatException e) {
                throw new IllegalArgumentException("Bad specification version format '" + str2 + "' in '" + str + "'. (Reason: " + e + ")");
            }
        }
        this.implementationTitle = str4;
        this.implementationVendor = str6;
        this.implementationVersion = str5;
        if (this.specificationTitle == null) {
            throw new NullPointerException("specificationTitle");
        }
        this.sections = strArr == null ? null : (String[]) strArr.clone();
    }

    public String getSpecificationTitle() {
        return this.specificationTitle;
    }

    public String getSpecificationVendor() {
        return this.specificationVendor;
    }

    public String getImplementationTitle() {
        return this.implementationTitle;
    }

    public org.apache.tools.ant.util.DeweyDecimal getSpecificationVersion() {
        return this.specificationVersion;
    }

    public String getImplementationVendor() {
        return this.implementationVendor;
    }

    public String getImplementationVersion() {
        return this.implementationVersion;
    }

    public String[] getSections() {
        String[] strArr = this.sections;
        if (strArr == null) {
            return null;
        }
        return (String[]) strArr.clone();
    }

    public Compatibility getCompatibilityWith(Specification specification) {
        if (!this.specificationTitle.equals(specification.getSpecificationTitle())) {
            return INCOMPATIBLE;
        }
        org.apache.tools.ant.util.DeweyDecimal specificationVersion = specification.getSpecificationVersion();
        org.apache.tools.ant.util.DeweyDecimal deweyDecimal = this.specificationVersion;
        if (deweyDecimal != null && (specificationVersion == null || !isCompatible(deweyDecimal, specificationVersion))) {
            return REQUIRE_SPECIFICATION_UPGRADE;
        }
        String str = this.implementationVendor;
        if (str != null && !str.equals(specification.getImplementationVendor())) {
            return REQUIRE_VENDOR_SWITCH;
        }
        String str2 = this.implementationVersion;
        if (str2 != null && !str2.equals(specification.getImplementationVersion())) {
            return REQUIRE_IMPLEMENTATION_CHANGE;
        }
        return COMPATIBLE;
    }

    public boolean isCompatibleWith(Specification specification) {
        return COMPATIBLE == getCompatibilityWith(specification);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(String.format("%s: %s%n", SPECIFICATION_TITLE, this.specificationTitle));
        org.apache.tools.ant.util.DeweyDecimal deweyDecimal = this.specificationVersion;
        if (deweyDecimal != null) {
            sb.append(String.format("%s: %s%n", SPECIFICATION_VERSION, deweyDecimal));
        }
        String str = this.specificationVendor;
        if (str != null) {
            sb.append(String.format("%s: %s%n", SPECIFICATION_VENDOR, str));
        }
        String str2 = this.implementationTitle;
        if (str2 != null) {
            sb.append(String.format("%s: %s%n", IMPLEMENTATION_TITLE, str2));
        }
        String str3 = this.implementationVersion;
        if (str3 != null) {
            sb.append(String.format("%s: %s%n", IMPLEMENTATION_VERSION, str3));
        }
        String str4 = this.implementationVendor;
        if (str4 != null) {
            sb.append(String.format("%s: %s%n", IMPLEMENTATION_VENDOR, str4));
        }
        return sb.toString();
    }

    private boolean isCompatible(org.apache.tools.ant.util.DeweyDecimal deweyDecimal, org.apache.tools.ant.util.DeweyDecimal deweyDecimal2) {
        return deweyDecimal.isGreaterThanOrEqual(deweyDecimal2);
    }

    private static List<Specification> removeDuplicates(List<Specification> list) {
        ArrayList arrayList = new ArrayList();
        final ArrayList arrayList2 = new ArrayList();
        while (!list.isEmpty()) {
            Specification specificationRemove = list.remove(0);
            Iterator<Specification> it = list.iterator();
            while (it.hasNext()) {
                Specification next = it.next();
                if (isEqual(specificationRemove, next)) {
                    Optional.ofNullable(next.getSections()).ifPresent(new Consumer() { // from class: org.apache.tools.ant.taskdefs.optional.extension.Specification$$ExternalSyntheticLambda3
                        @Override // java.util.function.Consumer
                        public final void accept(Object obj) {
                            Collections.addAll(arrayList2, (String[]) obj);
                        }
                    });
                    it.remove();
                }
            }
            arrayList.add(mergeInSections(specificationRemove, arrayList2));
            arrayList2.clear();
        }
        return arrayList;
    }

    private static boolean isEqual(Specification specification, Specification specification2) {
        return specification.getSpecificationTitle().equals(specification2.getSpecificationTitle()) && specification.getSpecificationVersion().isEqual(specification2.getSpecificationVersion()) && specification.getSpecificationVendor().equals(specification2.getSpecificationVendor()) && specification.getImplementationTitle().equals(specification2.getImplementationTitle()) && specification.getImplementationVersion().equals(specification2.getImplementationVersion()) && specification.getImplementationVendor().equals(specification2.getImplementationVendor());
    }

    private static Specification mergeInSections(Specification specification, List<String> list) {
        if (list.isEmpty()) {
            return specification;
        }
        return new Specification(specification.getSpecificationTitle(), specification.getSpecificationVersion().toString(), specification.getSpecificationVendor(), specification.getImplementationTitle(), specification.getImplementationVersion(), specification.getImplementationVendor(), (String[]) Stream.concat((Stream) Optional.ofNullable(specification.getSections()).map(new Function() { // from class: org.apache.tools.ant.taskdefs.optional.extension.Specification$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Stream.of((Object[]) obj);
            }
        }).orElse(Stream.empty()), list.stream()).toArray(new IntFunction() { // from class: org.apache.tools.ant.taskdefs.optional.extension.Specification$$ExternalSyntheticLambda1
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return Specification.lambda$mergeInSections$1(i);
            }
        }));
    }

    static /* synthetic */ String[] lambda$mergeInSections$1(int i) {
        return new String[i];
    }

    private static String getTrimmedString(String str) {
        if (str == null) {
            return null;
        }
        return str.trim();
    }

    private static Specification getSpecification(String str, Attributes attributes) throws ParseException {
        String trimmedString = getTrimmedString(attributes.getValue(SPECIFICATION_TITLE));
        if (trimmedString == null) {
            return null;
        }
        Attributes.Name name = SPECIFICATION_VENDOR;
        String trimmedString2 = getTrimmedString(attributes.getValue(name));
        if (trimmedString2 == null) {
            throw new ParseException(MISSING + name, 0);
        }
        Attributes.Name name2 = SPECIFICATION_VERSION;
        String trimmedString3 = getTrimmedString(attributes.getValue(name2));
        if (trimmedString3 == null) {
            throw new ParseException(MISSING + name2, 0);
        }
        Attributes.Name name3 = IMPLEMENTATION_TITLE;
        String trimmedString4 = getTrimmedString(attributes.getValue(name3));
        if (trimmedString4 == null) {
            throw new ParseException(MISSING + name3, 0);
        }
        Attributes.Name name4 = IMPLEMENTATION_VERSION;
        String trimmedString5 = getTrimmedString(attributes.getValue(name4));
        if (trimmedString5 == null) {
            throw new ParseException(MISSING + name4, 0);
        }
        Attributes.Name name5 = IMPLEMENTATION_VENDOR;
        String trimmedString6 = getTrimmedString(attributes.getValue(name5));
        if (trimmedString6 == null) {
            throw new ParseException(MISSING + name5, 0);
        }
        return new Specification(trimmedString, trimmedString3, trimmedString2, trimmedString4, trimmedString5, trimmedString6, new String[]{str});
    }
}
