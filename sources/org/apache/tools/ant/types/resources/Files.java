package org.apache.tools.ant.types.resources;

import java.io.File;
import java.util.Collections;
import java.util.Iterator;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Predicate;
import java.util.stream.Collectors;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DirectoryScanner;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.types.PatternSet;
import org.apache.tools.ant.types.Reference;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.selectors.AbstractSelectorContainer;
import org.apache.tools.ant.types.selectors.FileSelector;

/* JADX INFO: loaded from: classes2.dex */
public class Files extends AbstractSelectorContainer implements ResourceCollection {
    private Vector<PatternSet> additionalPatterns;
    private boolean caseSensitive;
    private PatternSet defaultPatterns;
    private DirectoryScanner ds;
    private boolean followSymlinks;
    private boolean useDefaultExcludes;

    @Override // org.apache.tools.ant.types.ResourceCollection
    public boolean isFilesystemOnly() {
        return true;
    }

    public Files() {
        this.defaultPatterns = new PatternSet();
        this.additionalPatterns = new Vector<>();
        this.useDefaultExcludes = true;
        this.caseSensitive = true;
        this.followSymlinks = true;
        this.ds = null;
    }

    protected Files(Files files) {
        this.defaultPatterns = new PatternSet();
        this.additionalPatterns = new Vector<>();
        this.useDefaultExcludes = true;
        this.caseSensitive = true;
        this.followSymlinks = true;
        this.ds = null;
        this.defaultPatterns = files.defaultPatterns;
        this.additionalPatterns = files.additionalPatterns;
        this.useDefaultExcludes = files.useDefaultExcludes;
        this.caseSensitive = files.caseSensitive;
        this.followSymlinks = files.followSymlinks;
        this.ds = files.ds;
        setProject(files.getProject());
    }

    @Override // org.apache.tools.ant.types.DataType
    public void setRefid(Reference reference) throws BuildException {
        if (hasPatterns(this.defaultPatterns)) {
            throw tooManyAttributes();
        }
        if (!this.additionalPatterns.isEmpty()) {
            throw noChildrenAllowed();
        }
        if (hasSelectors()) {
            throw noChildrenAllowed();
        }
        super.setRefid(reference);
    }

    public synchronized PatternSet createPatternSet() {
        PatternSet patternSet;
        if (isReference()) {
            throw noChildrenAllowed();
        }
        patternSet = new PatternSet();
        this.additionalPatterns.addElement(patternSet);
        this.ds = null;
        setChecked(false);
        return patternSet;
    }

    public synchronized PatternSet.NameEntry createInclude() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        this.ds = null;
        return this.defaultPatterns.createInclude();
    }

    public synchronized PatternSet.NameEntry createIncludesFile() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        this.ds = null;
        return this.defaultPatterns.createIncludesFile();
    }

    public synchronized PatternSet.NameEntry createExclude() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        this.ds = null;
        return this.defaultPatterns.createExclude();
    }

    public synchronized PatternSet.NameEntry createExcludesFile() {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        this.ds = null;
        return this.defaultPatterns.createExcludesFile();
    }

    public synchronized void setIncludes(String str) {
        checkAttributesAllowed();
        this.defaultPatterns.setIncludes(str);
        this.ds = null;
    }

    public synchronized void appendIncludes(String[] strArr) {
        checkAttributesAllowed();
        if (strArr != null) {
            for (String str : strArr) {
                this.defaultPatterns.createInclude().setName(str);
            }
            this.ds = null;
        }
    }

    public synchronized void setExcludes(String str) {
        checkAttributesAllowed();
        this.defaultPatterns.setExcludes(str);
        this.ds = null;
    }

    public synchronized void appendExcludes(String[] strArr) {
        checkAttributesAllowed();
        if (strArr != null) {
            for (String str : strArr) {
                this.defaultPatterns.createExclude().setName(str);
            }
            this.ds = null;
        }
    }

    public synchronized void setIncludesfile(File file) throws BuildException {
        checkAttributesAllowed();
        this.defaultPatterns.setIncludesfile(file);
        this.ds = null;
    }

    public synchronized void setExcludesfile(File file) throws BuildException {
        checkAttributesAllowed();
        this.defaultPatterns.setExcludesfile(file);
        this.ds = null;
    }

    public synchronized void setDefaultexcludes(boolean z) {
        checkAttributesAllowed();
        this.useDefaultExcludes = z;
        this.ds = null;
    }

    public synchronized boolean getDefaultexcludes() {
        return isReference() ? getRef().getDefaultexcludes() : this.useDefaultExcludes;
    }

    public synchronized void setCaseSensitive(boolean z) {
        checkAttributesAllowed();
        this.caseSensitive = z;
        this.ds = null;
    }

    public synchronized boolean isCaseSensitive() {
        return isReference() ? getRef().isCaseSensitive() : this.caseSensitive;
    }

    public synchronized void setFollowSymlinks(boolean z) {
        checkAttributesAllowed();
        this.followSymlinks = z;
        this.ds = null;
    }

    public synchronized boolean isFollowSymlinks() {
        return isReference() ? getRef().isFollowSymlinks() : this.followSymlinks;
    }

    @Override // java.lang.Iterable
    public synchronized Iterator<Resource> iterator() {
        if (isReference()) {
            return getRef().iterator();
        }
        ensureDirectoryScannerSetup();
        this.ds.scan();
        int includedFilesCount = this.ds.getIncludedFilesCount();
        int includedDirsCount = this.ds.getIncludedDirsCount();
        if (includedFilesCount + includedDirsCount == 0) {
            return Collections.emptyIterator();
        }
        FileResourceIterator fileResourceIterator = new FileResourceIterator(getProject());
        if (includedFilesCount > 0) {
            fileResourceIterator.addFiles(this.ds.getIncludedFiles());
        }
        if (includedDirsCount > 0) {
            fileResourceIterator.addFiles(this.ds.getIncludedDirectories());
        }
        return fileResourceIterator;
    }

    @Override // org.apache.tools.ant.types.ResourceCollection
    public synchronized int size() {
        if (isReference()) {
            return getRef().size();
        }
        ensureDirectoryScannerSetup();
        this.ds.scan();
        return this.ds.getIncludedFilesCount() + this.ds.getIncludedDirsCount();
    }

    public synchronized boolean hasPatterns() {
        if (isReference()) {
            return getRef().hasPatterns();
        }
        dieOnCircularReference();
        return hasPatterns(this.defaultPatterns) || this.additionalPatterns.stream().anyMatch(new Predicate() { // from class: org.apache.tools.ant.types.resources.Files$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.hasPatterns((PatternSet) obj);
            }
        });
    }

    @Override // org.apache.tools.ant.types.selectors.AbstractSelectorContainer, org.apache.tools.ant.types.selectors.SelectorContainer
    public synchronized void appendSelector(FileSelector fileSelector) {
        if (isReference()) {
            throw noChildrenAllowed();
        }
        super.appendSelector(fileSelector);
        this.ds = null;
    }

    @Override // org.apache.tools.ant.types.selectors.AbstractSelectorContainer, org.apache.tools.ant.types.DataType
    public String toString() {
        if (isReference()) {
            return getRef().toString();
        }
        return isEmpty() ? "" : (String) stream().map(new AbstractResourceCollectionWrapper$$ExternalSyntheticLambda0()).collect(Collectors.joining(File.pathSeparator));
    }

    @Override // org.apache.tools.ant.types.selectors.AbstractSelectorContainer, org.apache.tools.ant.types.DataType, org.apache.tools.ant.ProjectComponent
    public synchronized Object clone() {
        if (isReference()) {
            return getRef().clone();
        }
        Files files = (Files) super.clone();
        files.defaultPatterns = (PatternSet) this.defaultPatterns.clone();
        files.additionalPatterns = new Vector<>(this.additionalPatterns.size());
        Iterator<PatternSet> it = this.additionalPatterns.iterator();
        while (it.hasNext()) {
            files.additionalPatterns.add((PatternSet) it.next().clone());
        }
        return files;
    }

    public String[] mergeIncludes(Project project) {
        return mergePatterns(project).getIncludePatterns(project);
    }

    public String[] mergeExcludes(Project project) {
        return mergePatterns(project).getExcludePatterns(project);
    }

    public synchronized PatternSet mergePatterns(final Project project) {
        if (isReference()) {
            return getRef().mergePatterns(project);
        }
        dieOnCircularReference();
        final PatternSet patternSet = new PatternSet();
        patternSet.append(this.defaultPatterns, project);
        this.additionalPatterns.forEach(new Consumer() { // from class: org.apache.tools.ant.types.resources.Files$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                patternSet.append((PatternSet) obj, project);
            }
        });
        return patternSet;
    }

    protected Files getRef() {
        return (Files) getCheckedRef(Files.class);
    }

    private synchronized void ensureDirectoryScannerSetup() {
        dieOnCircularReference();
        if (this.ds == null) {
            this.ds = new DirectoryScanner();
            PatternSet patternSetMergePatterns = mergePatterns(getProject());
            this.ds.setIncludes(patternSetMergePatterns.getIncludePatterns(getProject()));
            this.ds.setExcludes(patternSetMergePatterns.getExcludePatterns(getProject()));
            this.ds.setSelectors(getSelectors(getProject()));
            if (this.useDefaultExcludes) {
                this.ds.addDefaultExcludes();
            }
            this.ds.setCaseSensitive(this.caseSensitive);
            this.ds.setFollowSymlinks(this.followSymlinks);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean hasPatterns(PatternSet patternSet) {
        String[] includePatterns = patternSet.getIncludePatterns(getProject());
        String[] excludePatterns = patternSet.getExcludePatterns(getProject());
        return (includePatterns != null && includePatterns.length > 0) || (excludePatterns != null && excludePatterns.length > 0);
    }
}
