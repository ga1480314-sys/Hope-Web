package org.eclipse.jgit.api;

import java.io.IOException;
import java.text.MessageFormat;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import org.apache.commons.lang3.StringUtils;
import org.eclipse.jgit.api.errors.JGitInternalException;
import org.eclipse.jgit.api.errors.MultipleParentsNotAllowedException;
import org.eclipse.jgit.api.errors.NoHeadException;
import org.eclipse.jgit.dircache.DirCacheCheckout;
import org.eclipse.jgit.events.WorkingTreeModifiedEvent;
import org.eclipse.jgit.internal.JGitText;
import org.eclipse.jgit.lib.AnyObjectId;
import org.eclipse.jgit.lib.NullProgressMonitor;
import org.eclipse.jgit.lib.ObjectId;
import org.eclipse.jgit.lib.ObjectIdRef;
import org.eclipse.jgit.lib.ProgressMonitor;
import org.eclipse.jgit.lib.Ref;
import org.eclipse.jgit.lib.Repository;
import org.eclipse.jgit.merge.ContentMergeStrategy;
import org.eclipse.jgit.merge.MergeMessageFormatter;
import org.eclipse.jgit.merge.MergeStrategy;
import org.eclipse.jgit.merge.Merger;
import org.eclipse.jgit.merge.ResolveMerger;
import org.eclipse.jgit.revwalk.RevCommit;
import org.eclipse.jgit.revwalk.RevWalk;
import org.eclipse.jgit.treewalk.FileTreeIterator;

/* JADX INFO: loaded from: classes3.dex */
public class CherryPickCommand extends GitCommand<CherryPickResult> {
    private List<Ref> commits;
    private ContentMergeStrategy contentStrategy;
    private Integer mainlineParentNumber;
    private ProgressMonitor monitor;
    private boolean noCommit;
    private String ourCommitName;
    private String reflogPrefix;
    private MergeStrategy strategy;

    protected CherryPickCommand(Repository repository) {
        super(repository);
        this.reflogPrefix = "cherry-pick:";
        this.commits = new LinkedList();
        this.ourCommitName = null;
        this.strategy = MergeStrategy.RECURSIVE;
        this.noCommit = false;
        this.monitor = NullProgressMonitor.INSTANCE;
    }

    /* JADX WARN: Code duplicated, block: B:105:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x01f9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:80:0x01ff  */
    /* JADX WARN: Code duplicated, block: B:92:0x01fb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // org.eclipse.jgit.api.GitCommand, java.util.concurrent.Callable
    public CherryPickResult call() throws Throwable {
        Throwable th;
        Throwable th2;
        boolean zMerge;
        Map<String, ResolveMerger.MergeFailureReason> failingPaths;
        List<String> unmergedPaths;
        Throwable th3;
        LinkedList linkedList = new LinkedList();
        checkCallable();
        char c = 0;
        try {
            RevWalk revWalk = new RevWalk(this.repo);
            try {
                Ref refExactRef = this.repo.exactRef("HEAD");
                if (refExactRef == null) {
                    throw new NoHeadException(JGitText.get().commitOnRepoWithoutHEADCurrentlyNotSupported);
                }
                RevCommit commit = revWalk.parseCommit(refExactRef.getObjectId());
                for (Ref ref : this.commits) {
                    ObjectId peeledObjectId = ref.getPeeledObjectId();
                    if (peeledObjectId == null) {
                        peeledObjectId = ref.getObjectId();
                    }
                    RevCommit commit2 = revWalk.parseCommit(peeledObjectId);
                    RevCommit parentCommit = getParentCommit(commit2, revWalk);
                    String strCalculateOurName = calculateOurName(refExactRef);
                    String str = String.valueOf(commit2.getId().abbreviate(7).name()) + StringUtils.SPACE + commit2.getShortMessage();
                    Merger mergerNewMerger = this.strategy.newMerger(this.repo);
                    mergerNewMerger.setProgressMonitor(this.monitor);
                    if (mergerNewMerger instanceof ResolveMerger) {
                        ResolveMerger resolveMerger = (ResolveMerger) mergerNewMerger;
                        resolveMerger.setContentMergeStrategy(this.contentStrategy);
                        String[] strArr = new String[3];
                        strArr[c] = "BASE";
                        strArr[1] = strCalculateOurName;
                        strArr[2] = str;
                        resolveMerger.setCommitNames(strArr);
                        resolveMerger.setWorkingTreeIterator(new FileTreeIterator(this.repo));
                        resolveMerger.setBase(parentCommit.getTree());
                        AnyObjectId[] anyObjectIdArr = new AnyObjectId[2];
                        anyObjectIdArr[c] = commit;
                        anyObjectIdArr[1] = commit2;
                        boolean zMerge2 = mergerNewMerger.merge(anyObjectIdArr);
                        failingPaths = resolveMerger.getFailingPaths();
                        unmergedPaths = resolveMerger.getUnmergedPaths();
                        if (resolveMerger.getModifiedFiles().isEmpty()) {
                            th = null;
                        } else {
                            th = null;
                            this.repo.fireEvent(new WorkingTreeModifiedEvent(resolveMerger.getModifiedFiles(), null));
                        }
                        zMerge = zMerge2;
                    } else {
                        th = null;
                        zMerge = mergerNewMerger.merge(commit, commit2);
                        failingPaths = null;
                        unmergedPaths = null;
                    }
                    if (!zMerge) {
                        try {
                            if (failingPaths != null && !failingPaths.isEmpty()) {
                                CherryPickResult cherryPickResult = new CherryPickResult(failingPaths);
                                revWalk.close();
                                return cherryPickResult;
                            }
                            String withConflicts = unmergedPaths != null ? new MergeMessageFormatter().formatWithConflicts(commit2.getFullMessage(), unmergedPaths) : commit2.getFullMessage();
                            if (!this.noCommit) {
                                this.repo.writeCherryPickHead(commit2.getId());
                            }
                            this.repo.writeMergeCommitMsg(withConflicts);
                            CherryPickResult cherryPickResult2 = CherryPickResult.CONFLICT;
                            revWalk.close();
                            return cherryPickResult2;
                        } catch (Throwable th4) {
                            th = th4;
                            th2 = th;
                            if (th2 == null) {
                                throw th;
                            }
                            if (th2 == th) {
                                throw th2;
                            }
                            try {
                                th2.addSuppressed(th);
                                throw th2;
                            } catch (IOException e) {
                                throw new JGitInternalException(MessageFormat.format(JGitText.get().exceptionCaughtDuringExecutionOfCherryPickCommand, e), e);
                            }
                            throw new JGitInternalException(MessageFormat.format(JGitText.get().exceptionCaughtDuringExecutionOfCherryPickCommand, e), e);
                        }
                    }
                    if (!AnyObjectId.isEqual(commit.getTree().getId(), mergerNewMerger.getResultTreeId())) {
                        DirCacheCheckout dirCacheCheckout = new DirCacheCheckout(this.repo, commit.getTree(), this.repo.lockDirCache(), mergerNewMerger.getResultTreeId());
                        dirCacheCheckout.setFailOnConflict(true);
                        dirCacheCheckout.setProgressMonitor(this.monitor);
                        dirCacheCheckout.checkout();
                        if (!this.noCommit) {
                            try {
                                Git git = new Git(getRepository());
                                try {
                                    RevCommit revCommitCall = git.commit().setMessage(commit2.getFullMessage()).setReflogComment(String.valueOf(this.reflogPrefix) + StringUtils.SPACE + commit2.getShortMessage()).setAuthor(commit2.getAuthorIdent()).setNoVerify(true).call();
                                    git.close();
                                    commit = revCommitCall;
                                } catch (Throwable th5) {
                                    th3 = th5;
                                    try {
                                        git.close();
                                        throw th3;
                                    } catch (Throwable th6) {
                                        th = th6;
                                        if (th3 == null) {
                                            throw th;
                                        }
                                        if (th3 == th) {
                                            throw th3;
                                        }
                                        th3.addSuppressed(th);
                                        throw th3;
                                    }
                                }
                            } catch (Throwable th7) {
                                th = th7;
                                th3 = th;
                            }
                        }
                        linkedList.add(ref);
                    }
                    c = 0;
                }
                try {
                    revWalk.close();
                    return new CherryPickResult(commit, linkedList);
                } catch (Throwable th8) {
                    th = th8;
                    th2 = null;
                    if (th2 == null) {
                        throw th;
                    }
                    if (th2 == th) {
                        throw th2;
                    }
                    th2.addSuppressed(th);
                    throw th2;
                    throw new JGitInternalException(MessageFormat.format(JGitText.get().exceptionCaughtDuringExecutionOfCherryPickCommand, e), e);
                }
            } catch (Throwable th9) {
                th2 = th9;
                try {
                    revWalk.close();
                    throw th2;
                } catch (Throwable th10) {
                    th = th10;
                    if (th2 == null) {
                        throw th;
                    }
                    if (th2 == th) {
                        throw th2;
                    }
                    th2.addSuppressed(th);
                    throw th2;
                    throw new JGitInternalException(MessageFormat.format(JGitText.get().exceptionCaughtDuringExecutionOfCherryPickCommand, e), e);
                }
            }
        } catch (Throwable th11) {
            th = th11;
            th = null;
        }
    }

    private RevCommit getParentCommit(RevCommit revCommit, RevWalk revWalk) throws MultipleParentsNotAllowedException, IOException {
        RevCommit parent;
        Integer num = this.mainlineParentNumber;
        if (num == null) {
            if (revCommit.getParentCount() != 1) {
                throw new MultipleParentsNotAllowedException(MessageFormat.format(JGitText.get().canOnlyCherryPickCommitsWithOneParent, revCommit.name(), Integer.valueOf(revCommit.getParentCount())));
            }
            parent = revCommit.getParent(0);
        } else {
            if (num.intValue() > revCommit.getParentCount()) {
                throw new JGitInternalException(MessageFormat.format(JGitText.get().commitDoesNotHaveGivenParent, revCommit, this.mainlineParentNumber));
            }
            parent = revCommit.getParent(this.mainlineParentNumber.intValue() - 1);
        }
        revWalk.parseHeaders(parent);
        return parent;
    }

    public CherryPickCommand include(Ref ref) {
        checkCallable();
        this.commits.add(ref);
        return this;
    }

    public CherryPickCommand include(AnyObjectId anyObjectId) {
        return include(anyObjectId.getName(), anyObjectId);
    }

    public CherryPickCommand include(String str, AnyObjectId anyObjectId) {
        return include(new ObjectIdRef.Unpeeled(Ref.Storage.LOOSE, str, anyObjectId.copy()));
    }

    public CherryPickCommand setOurCommitName(String str) {
        this.ourCommitName = str;
        return this;
    }

    public CherryPickCommand setReflogPrefix(String str) {
        this.reflogPrefix = str;
        return this;
    }

    public CherryPickCommand setStrategy(MergeStrategy mergeStrategy) {
        this.strategy = mergeStrategy;
        return this;
    }

    public CherryPickCommand setContentMergeStrategy(ContentMergeStrategy contentMergeStrategy) {
        this.contentStrategy = contentMergeStrategy;
        return this;
    }

    public CherryPickCommand setMainlineParentNumber(int i) {
        this.mainlineParentNumber = Integer.valueOf(i);
        return this;
    }

    public CherryPickCommand setNoCommit(boolean z) {
        this.noCommit = z;
        return this;
    }

    public CherryPickCommand setProgressMonitor(ProgressMonitor progressMonitor) {
        if (progressMonitor == null) {
            progressMonitor = NullProgressMonitor.INSTANCE;
        }
        this.monitor = progressMonitor;
        return this;
    }

    private String calculateOurName(Ref ref) {
        String str = this.ourCommitName;
        return str != null ? str : Repository.shortenRefName(ref.getTarget().getName());
    }

    public String toString() {
        return "CherryPickCommand [repo=" + this.repo + ",\ncommits=" + this.commits + ",\nmainlineParentNumber=" + this.mainlineParentNumber + ", noCommit=" + this.noCommit + ", ourCommitName=" + this.ourCommitName + ", reflogPrefix=" + this.reflogPrefix + ", strategy=" + this.strategy + "]";
    }
}
