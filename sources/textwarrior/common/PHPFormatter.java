package textwarrior.common;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.sequences.SequencesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.apache.commons.lang3.StringUtils;
import org.apache.commons.text.StringSubstitutor;
import org.eclipse.jgit.transport.RefSpec;
import org.eclipse.jgit.transport.WalkEncryption;

/* JADX INFO: compiled from: PHPFormatter.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0004"}, d2 = {"Ltextwarrior/common/PHPFormatter;", "", "()V", "Companion", "VenterCodeEditor_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class PHPFormatter {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    /* JADX INFO: compiled from: PHPFormatter.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004¨\u0006\u0006"}, d2 = {"Ltextwarrior/common/PHPFormatter$Companion;", "", "()V", "formatPhpCode", "", "unformattedCode", "VenterCodeEditor_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final String formatPhpCode(String unformattedCode) {
            Iterator it;
            String str;
            Intrinsics.checkNotNullParameter(unformattedCode, "unformattedCode");
            int i = 0;
            List listSplit$default = StringsKt.split$default((CharSequence) new Regex("(\"(?:\\\\.|[^\"\\\\])*\")|('(?:\\\\.|[^'\\\\])*')|/\\*(.|\\n|\\r)*\\*/|//.*|[{]|[}]|;|#.*").replace(unformattedCode, new Function1<MatchResult, CharSequence>() { // from class: textwarrior.common.PHPFormatter$Companion$formatPhpCode$code$1
                @Override // kotlin.jvm.functions.Function1
                public final CharSequence invoke(MatchResult it2) {
                    Intrinsics.checkNotNullParameter(it2, "it");
                    String value = it2.getValue();
                    if (StringsKt.startsWith$default(value, "//", false, 2, (Object) null) || StringsKt.startsWith$default(value, "#", false, 2, (Object) null)) {
                        return value;
                    }
                    if (StringsKt.startsWith$default(value, RefSpec.WILDCARD_SUFFIX, false, 2, (Object) null) && StringsKt.endsWith$default(value, "*/", false, 2, (Object) null)) {
                        if (StringsKt.indexOf$default((CharSequence) value, "\n", 0, false, 6, (Object) null) == -1) {
                            String strSubstring = value.substring(2, value.length() - 2);
                            Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
                            value = "\n/*\n" + strSubstring + "\n*/\n";
                        }
                        return value;
                    }
                    if (Intrinsics.areEqual(value, "{")) {
                        return "\n{\n";
                    }
                    if (Intrinsics.areEqual(value, StringSubstitutor.DEFAULT_VAR_END)) {
                        return "\n}\n";
                    }
                    return Intrinsics.areEqual(value, ";") ? ";\n" : value;
                }
            }), new String[]{"\n"}, false, 0, 6, (Object) null);
            ArrayList arrayList = new ArrayList();
            Iterator it2 = listSplit$default.iterator();
            int i2 = 0;
            int i3 = 0;
            while (it2.hasNext()) {
                String str2 = (String) it2.next();
                String str3 = str2;
                for (MatchResult matchResult : Regex.findAll$default(new Regex("(\"(?:\\\\.|[^\"\\\\])*\")|('(?:\\\\.|[^'\\\\])*')|/\\*|\\*/|//.*|#.*"), str3, i, 2, null)) {
                    if (Intrinsics.areEqual(matchResult.getValue(), RefSpec.WILDCARD_SUFFIX)) {
                        i2 = 1;
                    }
                    if (Intrinsics.areEqual(matchResult.getValue(), "*/")) {
                        i2 = i;
                    }
                }
                StringBuilder sb = new StringBuilder();
                String str4 = StringUtils.SPACE;
                if (i2 != 0) {
                    sb.append(StringsKt.trim((CharSequence) str3).toString());
                    it = it2;
                    str = StringUtils.SPACE;
                } else {
                    int length = i;
                    for (String str5 : SequencesKt.toList(SequencesKt.map(Regex.findAll$default(new Regex("(\"(?:\\\\.|[^\"\\\\])*\")|('(?:\\\\.|[^'\\\\])*')|//.*|#.*"), str3, i, 2, null), new Function1<MatchResult, String>() { // from class: textwarrior.common.PHPFormatter$Companion$formatPhpCode$segments$1
                        @Override // kotlin.jvm.functions.Function1
                        public final String invoke(MatchResult it3) {
                            Intrinsics.checkNotNullParameter(it3, "it");
                            return it3.getValue();
                        }
                    }))) {
                        int i4 = length;
                        Iterator it3 = it2;
                        String str6 = str4;
                        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str3, str5, length, false, 4, (Object) null);
                        if (iIndexOf$default > i4) {
                            String strSubstring = str2.substring(i4, iIndexOf$default);
                            Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
                            sb.append(new Regex(WalkEncryption.Vals.REGEX_WS).replace(strSubstring, str6));
                        }
                        sb.append(str5);
                        length = iIndexOf$default + str5.length();
                        str4 = str6;
                        it2 = it3;
                    }
                    it = it2;
                    int i5 = length;
                    str = str4;
                    if (i5 < str2.length()) {
                        String strSubstring2 = str2.substring(i5);
                        Intrinsics.checkNotNullExpressionValue(strSubstring2, "this as java.lang.String).substring(startIndex)");
                        sb.append(new Regex(WalkEncryption.Vals.REGEX_WS).replace(strSubstring2, str));
                    }
                }
                String string = sb.toString();
                Intrinsics.checkNotNullExpressionValue(string, "formattedLine.toString()");
                arrayList.add(string);
                String string2 = sb.toString();
                Intrinsics.checkNotNullExpressionValue(string2, "formattedLine.toString()");
                String string3 = StringsKt.trim((CharSequence) string2).toString();
                String str7 = string3;
                if ((str7.length() == 0) && i2 == 0) {
                    arrayList.remove(CollectionsKt.getLastIndex(arrayList));
                } else if (str7.length() > 0) {
                    arrayList.set(CollectionsKt.getLastIndex(arrayList), StringsKt.repeat(str, i3 * 4) + string3);
                    if (Intrinsics.areEqual(string3, "{")) {
                        i3++;
                    } else if (Intrinsics.areEqual(string3, StringSubstitutor.DEFAULT_VAR_END)) {
                        if (i3 > 0) {
                            i3--;
                        }
                        arrayList.set(CollectionsKt.getLastIndex(arrayList), StringsKt.repeat(str, i3 * 4) + string3);
                    }
                }
                it2 = it;
                i = 0;
            }
            return CollectionsKt.joinToString$default(arrayList, "\n", null, null, 0, null, null, 62, null);
        }
    }
}
