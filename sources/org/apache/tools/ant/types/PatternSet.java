package org.apache.tools.ant.types;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.StringTokenizer;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.Predicate;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.PropertyHelper;

/* JADX INFO: loaded from: classes2.dex */
public class PatternSet extends DataType implements Cloneable {
    private List<NameEntry> includeList = new ArrayList();
    private List<NameEntry> excludeList = new ArrayList();
    private List<PatternFileNameEntry> includesFileList = new ArrayList();
    private List<PatternFileNameEntry> excludesFileList = new ArrayList();

    public class NameEntry {
        private Object ifCond;
        private String name;
        private Object unlessCond;

        public NameEntry() {
        }

        public void setName(String str) {
            this.name = str;
        }

        public void setIf(Object obj) {
            this.ifCond = obj;
        }

        public void setIf(String str) {
            setIf((Object) str);
        }

        public void setUnless(Object obj) {
            this.unlessCond = obj;
        }

        public void setUnless(String str) {
            setUnless((Object) str);
        }

        public String getName() {
            return this.name;
        }

        public String evalName(Project project) {
            if (valid(project)) {
                return this.name;
            }
            return null;
        }

        private boolean valid(Project project) {
            PropertyHelper propertyHelper = PropertyHelper.getPropertyHelper(project);
            return propertyHelper.testIfCondition(this.ifCond) && propertyHelper.testUnlessCondition(this.unlessCond);
        }

        public String toString() {
            String str;
            StringBuilder sb = new StringBuilder();
            String str2 = this.name;
            if (str2 == null) {
                sb.append("noname");
            } else {
                sb.append(str2);
            }
            if (this.ifCond != null || this.unlessCond != null) {
                sb.append(":");
                if (this.ifCond != null) {
                    sb.append("if->");
                    sb.append(this.ifCond);
                    str = ";";
                } else {
                    str = "";
                }
                if (this.unlessCond != null) {
                    sb.append(str);
                    sb.append("unless->");
                    sb.append(this.unlessCond);
                }
            }
            return sb.toString();
        }
    }

    public class PatternFileNameEntry extends NameEntry {
        private String encoding;

        public PatternFileNameEntry() {
            super();
        }

        public final void setEncoding(String str) {
            this.encoding = str;
        }

        public final String getEncoding() {
            return this.encoding;
        }

        @Override // org.apache.tools.ant.types.PatternSet.NameEntry
        public String toString() {
            String string = super.toString();
            return this.encoding == null ? string : string + ";encoding->" + this.encoding;
        }
    }

    private static final class InvertedPatternSet extends PatternSet {
        private InvertedPatternSet(PatternSet patternSet) {
            setProject(patternSet.getProject());
            addConfiguredPatternset(patternSet);
        }

        @Override // org.apache.tools.ant.types.PatternSet
        public String[] getIncludePatterns(Project project) {
            return super.getExcludePatterns(project);
        }

        @Override // org.apache.tools.ant.types.PatternSet
        public String[] getExcludePatterns(Project project) {
            return super.getIncludePatterns(project);
        }
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) throws BuildException {
        if (!this.includeList.isEmpty() || !this.excludeList.isEmpty()) {
            throw tooManyAttributes();
        }
        super.setRefid(reference);
    }

    public void addConfiguredPatternset(PatternSet patternSet) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        String[] includePatterns = patternSet.getIncludePatterns(getProject());
        String[] excludePatterns = patternSet.getExcludePatterns(getProject());
        if (includePatterns != null) {
            for (String str : includePatterns) {
                createInclude().setName(str);
            }
        }
        if (excludePatterns != null) {
            for (String str2 : excludePatterns) {
                createExclude().setName(str2);
            }
        }
    }

    public NameEntry createInclude() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        return addPatternToList(this.includeList);
    }

    public NameEntry createIncludesFile() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        return addPatternFileToList(this.includesFileList);
    }

    public NameEntry createExclude() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        return addPatternToList(this.excludeList);
    }

    public NameEntry createExcludesFile() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        return addPatternFileToList(this.excludesFileList);
    }

    public void setIncludes(String str) {
        if (isReference()) {
            throw tooManyAttributes();
        }
        if (str == null || str.isEmpty()) {
            return;
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str, ", ", false);
        while (stringTokenizer.hasMoreTokens()) {
            createInclude().setName(stringTokenizer.nextToken());
        }
    }

    public void setExcludes(String str) {
        if (isReference()) {
            throw tooManyAttributes();
        }
        if (str == null || str.isEmpty()) {
            return;
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str, ", ", false);
        while (stringTokenizer.hasMoreTokens()) {
            createExclude().setName(stringTokenizer.nextToken());
        }
    }

    private NameEntry addPatternToList(List<NameEntry> list) {
        NameEntry nameEntry = new NameEntry();
        list.add(nameEntry);
        return nameEntry;
    }

    private PatternFileNameEntry addPatternFileToList(List<PatternFileNameEntry> list) {
        PatternFileNameEntry patternFileNameEntry = new PatternFileNameEntry();
        list.add(patternFileNameEntry);
        return patternFileNameEntry;
    }

    public void setIncludesfile(File file) throws BuildException {
        if (isReference()) {
            throw tooManyAttributes();
        }
        createIncludesFile().setName(file.getAbsolutePath());
    }

    public void setExcludesfile(File file) throws BuildException {
        if (isReference()) {
            throw tooManyAttributes();
        }
        createExcludesFile().setName(file.getAbsolutePath());
    }

    private void readPatterns(File file, String str, final List<NameEntry> list, final Project project) throws BuildException {
        InputStreamReader inputStreamReader;
        try {
            if (str == null) {
                inputStreamReader = new FileReader(file);
            } else {
                inputStreamReader = new InputStreamReader(new FileInputStream(file), str);
            }
            try {
                BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
                try {
                    Stream<String> streamFilter = bufferedReader.lines().filter(new Predicate() { // from class: org.apache.tools.ant.types.PatternSet$$ExternalSyntheticLambda0
                        @Override // java.util.function.Predicate
                        public final boolean test(Object obj) {
                            return ((String) obj).isEmpty();
                        }
                    }.negate());
                    Objects.requireNonNull(project);
                    streamFilter.map(new Function() { // from class: org.apache.tools.ant.types.PatternSet$$ExternalSyntheticLambda1
                        @Override // java.util.function.Function
                        public final Object apply(Object obj) {
                            return project.replaceProperties((String) obj);
                        }
                    }).forEach(new Consumer() { // from class: org.apache.tools.ant.types.PatternSet$$ExternalSyntheticLambda2
                        @Override // java.util.function.Consumer
                        public final void accept(Object obj) {
                            this.f$0.m2132lambda$readPatterns$0$orgapachetoolsanttypesPatternSet(list, (String) obj);
                        }
                    });
                    bufferedReader.close();
                    inputStreamReader.close();
                } catch (Throwable th) {
                    try {
                        bufferedReader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                try {
                    inputStreamReader.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        } catch (IOException e) {
            throw new BuildException("An error occurred while reading from pattern file: " + file, e);
        }
    }

    /* JADX INFO: renamed from: lambda$readPatterns$0$org-apache-tools-ant-types-PatternSet, reason: not valid java name */
    /* synthetic */ void m2132lambda$readPatterns$0$orgapachetoolsanttypesPatternSet(List list, String str) {
        addPatternToList(list).setName(str);
    }

    public void append(PatternSet patternSet, Project project) {
        if (isReference()) {
            throw new BuildException("Cannot append to a reference");
        }
        dieOnCircularReference(project);
        String[] includePatterns = patternSet.getIncludePatterns(project);
        if (includePatterns != null) {
            for (String str : includePatterns) {
                createInclude().setName(str);
            }
        }
        String[] excludePatterns = patternSet.getExcludePatterns(project);
        if (excludePatterns != null) {
            for (String str2 : excludePatterns) {
                createExclude().setName(str2);
            }
        }
    }

    public String[] getIncludePatterns(Project project) {
        if (isReference()) {
            return getRef(project).getIncludePatterns(project);
        }
        dieOnCircularReference(project);
        readFiles(project);
        return makeArray(this.includeList, project);
    }

    public String[] getExcludePatterns(Project project) {
        if (isReference()) {
            return getRef(project).getExcludePatterns(project);
        }
        dieOnCircularReference(project);
        readFiles(project);
        return makeArray(this.excludeList, project);
    }

    public boolean hasPatterns(Project project) {
        if (isReference()) {
            return getRef(project).hasPatterns(project);
        }
        dieOnCircularReference(project);
        return (this.includesFileList.isEmpty() && this.excludesFileList.isEmpty() && this.includeList.isEmpty() && this.excludeList.isEmpty()) ? false : true;
    }

    private PatternSet getRef(Project project) {
        return (PatternSet) getCheckedRef(PatternSet.class, getDataTypeName(), project);
    }

    private String[] makeArray(List<NameEntry> list, final Project project) {
        if (list.isEmpty()) {
            return null;
        }
        return (String[]) list.stream().map(new Function() { // from class: org.apache.tools.ant.types.PatternSet$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((PatternSet.NameEntry) obj).evalName(project);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.types.PatternSet$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Objects.nonNull((String) obj);
            }
        }).filter(new Predicate() { // from class: org.apache.tools.ant.types.PatternSet$$ExternalSyntheticLambda5
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return PatternSet.lambda$makeArray$2((String) obj);
            }
        }).toArray(new IntFunction() { // from class: org.apache.tools.ant.types.PatternSet$$ExternalSyntheticLambda6
            @Override // java.util.function.IntFunction
            public final Object apply(int i) {
                return PatternSet.lambda$makeArray$3(i);
            }
        });
    }

    static /* synthetic */ boolean lambda$makeArray$2(String str) {
        return !str.isEmpty();
    }

    static /* synthetic */ String[] lambda$makeArray$3(int i) {
        return new String[i];
    }

    private void readFiles(Project project) {
        if (!this.includesFileList.isEmpty()) {
            for (PatternFileNameEntry patternFileNameEntry : this.includesFileList) {
                String strEvalName = patternFileNameEntry.evalName(project);
                if (strEvalName != null) {
                    File fileResolveFile = project.resolveFile(strEvalName);
                    if (!fileResolveFile.exists()) {
                        throw new BuildException("Includesfile " + fileResolveFile.getAbsolutePath() + " not found.");
                    }
                    readPatterns(fileResolveFile, patternFileNameEntry.getEncoding(), this.includeList, project);
                }
            }
            this.includesFileList.clear();
        }
        if (this.excludesFileList.isEmpty()) {
            return;
        }
        for (PatternFileNameEntry patternFileNameEntry2 : this.excludesFileList) {
            String strEvalName2 = patternFileNameEntry2.evalName(project);
            if (strEvalName2 != null) {
                File fileResolveFile2 = project.resolveFile(strEvalName2);
                if (!fileResolveFile2.exists()) {
                    throw new BuildException("Excludesfile " + fileResolveFile2.getAbsolutePath() + " not found.");
                }
                readPatterns(fileResolveFile2, patternFileNameEntry2.getEncoding(), this.excludeList, project);
            }
        }
        this.excludesFileList.clear();
    }

    @Override // org.apache.tools.ant.types.DataType
    public String toString() {
        return String.format("patternSet{ includes: %s excludes: %s }", this.includeList, this.excludeList);
    }

    @Override // org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public Object clone() {
        try {
            PatternSet patternSet = (PatternSet) super.clone();
            patternSet.includeList = new ArrayList(this.includeList);
            patternSet.excludeList = new ArrayList(this.excludeList);
            patternSet.includesFileList = new ArrayList(this.includesFileList);
            patternSet.excludesFileList = new ArrayList(this.excludesFileList);
            return patternSet;
        } catch (CloneNotSupportedException e) {
            throw new BuildException(e);
        }
    }

    public void addConfiguredInvert(PatternSet patternSet) {
        addConfiguredPatternset(new InvertedPatternSet());
    }
}
