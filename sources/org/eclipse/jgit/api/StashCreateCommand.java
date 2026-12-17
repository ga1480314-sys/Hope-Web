package org.eclipse.jgit.api;

import java.io.IOException;
import org.eclipse.jgit.api.errors.GitAPIException;
import org.eclipse.jgit.api.errors.JGitInternalException;
import org.eclipse.jgit.api.errors.NoHeadException;
import org.eclipse.jgit.internal.JGitText;
import org.eclipse.jgit.lib.CommitBuilder;
import org.eclipse.jgit.lib.Constants;
import org.eclipse.jgit.lib.ObjectId;
import org.eclipse.jgit.lib.ObjectReader;
import org.eclipse.jgit.lib.PersonIdent;
import org.eclipse.jgit.lib.Ref;
import org.eclipse.jgit.lib.RefUpdate;
import org.eclipse.jgit.lib.Repository;
import org.eclipse.jgit.revwalk.RevCommit;
import org.eclipse.jgit.revwalk.RevWalk;

/* JADX INFO: loaded from: classes3.dex */
public class StashCreateCommand extends GitCommand<RevCommit> {
    private static final String MSG_INDEX = "index on {0}: {1} {2}";
    private static final String MSG_UNTRACKED = "untracked files on {0}: {1} {2}";
    private static final String MSG_WORKING_DIR = "WIP on {0}: {1} {2}";
    private boolean includeUntracked;
    private String indexMessage;
    private PersonIdent person;
    private String ref;
    private String workingDirectoryMessage;

    public StashCreateCommand(Repository repository) {
        super(repository);
        this.indexMessage = MSG_INDEX;
        this.workingDirectoryMessage = MSG_WORKING_DIR;
        this.ref = Constants.R_STASH;
        this.person = new PersonIdent(repository);
    }

    public StashCreateCommand setIndexMessage(String str) {
        this.indexMessage = str;
        return this;
    }

    public StashCreateCommand setWorkingDirectoryMessage(String str) {
        this.workingDirectoryMessage = str;
        return this;
    }

    public StashCreateCommand setPerson(PersonIdent personIdent) {
        this.person = personIdent;
        return this;
    }

    public StashCreateCommand setRef(String str) {
        this.ref = str;
        return this;
    }

    public StashCreateCommand setIncludeUntracked(boolean z) {
        this.includeUntracked = z;
        return this;
    }

    private RevCommit parseCommit(ObjectReader objectReader, ObjectId objectId) throws IOException {
        Throwable th = null;
        try {
            RevWalk revWalk = new RevWalk(objectReader);
            try {
                return revWalk.parseCommit(objectId);
            } finally {
                revWalk.close();
            }
        } catch (Throwable th2) {
            if (0 == 0) {
                throw th2;
            }
            if (null != th2) {
                th.addSuppressed(th2);
            }
            throw null;
        }
    }

    private CommitBuilder createBuilder() {
        CommitBuilder commitBuilder = new CommitBuilder();
        PersonIdent personIdent = this.person;
        if (personIdent == null) {
            personIdent = new PersonIdent(this.repo);
        }
        commitBuilder.setAuthor(personIdent);
        commitBuilder.setCommitter(personIdent);
        return commitBuilder;
    }

    private void updateStashRef(ObjectId objectId, PersonIdent personIdent, String str) throws IOException {
        if (this.ref == null) {
            return;
        }
        Ref refFindRef = this.repo.findRef(this.ref);
        RefUpdate refUpdateUpdateRef = this.repo.updateRef(this.ref);
        refUpdateUpdateRef.setNewObjectId(objectId);
        refUpdateUpdateRef.setRefLogIdent(personIdent);
        refUpdateUpdateRef.setRefLogMessage(str, false);
        refUpdateUpdateRef.setForceRefLog(true);
        if (refFindRef != null) {
            refUpdateUpdateRef.setExpectedOldObjectId(refFindRef.getObjectId());
        } else {
            refUpdateUpdateRef.setExpectedOldObjectId(ObjectId.zeroId());
        }
        refUpdateUpdateRef.forceUpdate();
    }

    private Ref getHead() throws GitAPIException {
        try {
            Ref refExactRef = this.repo.exactRef("HEAD");
            if (refExactRef == null || refExactRef.getObjectId() == null) {
                throw new NoHeadException(JGitText.get().headRequiredToStash);
            }
            return refExactRef;
        } catch (IOException e) {
            throw new JGitInternalException(JGitText.get().stashFailed, e);
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0407 */
    /* JADX WARN: Code duplicated, block: B:110:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:111:0x01e2 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:117:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:120:0x023a A[Catch: all -> 0x039a, TryCatch #28 {all -> 0x039a, blocks: (B:118:0x01f0, B:120:0x023a, B:121:0x0246, B:123:0x024c, B:126:0x0291, B:128:0x0297, B:137:0x02b8, B:139:0x02c0, B:140:0x02c3, B:142:0x0305, B:143:0x0309, B:146:0x0310, B:130:0x029d, B:131:0x02a5, B:133:0x02ab, B:134:0x02af, B:136:0x02b5, B:167:0x0374, B:168:0x0386, B:124:0x0285), top: B:285:0x01f0 }] */
    /* JADX WARN: Code duplicated, block: B:124:0x0285 A[Catch: all -> 0x039a, LOOP:1: B:121:0x0246->B:124:0x0285, LOOP_END, TryCatch #28 {all -> 0x039a, blocks: (B:118:0x01f0, B:120:0x023a, B:121:0x0246, B:123:0x024c, B:126:0x0291, B:128:0x0297, B:137:0x02b8, B:139:0x02c0, B:140:0x02c3, B:142:0x0305, B:143:0x0309, B:146:0x0310, B:130:0x029d, B:131:0x02a5, B:133:0x02ab, B:134:0x02af, B:136:0x02b5, B:167:0x0374, B:168:0x0386, B:124:0x0285), top: B:285:0x01f0 }] */
    /* JADX WARN: Code duplicated, block: B:125:0x0290  */
    /* JADX WARN: Code duplicated, block: B:130:0x029d A[Catch: all -> 0x039a, TryCatch #28 {all -> 0x039a, blocks: (B:118:0x01f0, B:120:0x023a, B:121:0x0246, B:123:0x024c, B:126:0x0291, B:128:0x0297, B:137:0x02b8, B:139:0x02c0, B:140:0x02c3, B:142:0x0305, B:143:0x0309, B:146:0x0310, B:130:0x029d, B:131:0x02a5, B:133:0x02ab, B:134:0x02af, B:136:0x02b5, B:167:0x0374, B:168:0x0386, B:124:0x0285), top: B:285:0x01f0 }] */
    /* JADX WARN: Code duplicated, block: B:139:0x02c0 A[Catch: all -> 0x039a, TryCatch #28 {all -> 0x039a, blocks: (B:118:0x01f0, B:120:0x023a, B:121:0x0246, B:123:0x024c, B:126:0x0291, B:128:0x0297, B:137:0x02b8, B:139:0x02c0, B:140:0x02c3, B:142:0x0305, B:143:0x0309, B:146:0x0310, B:130:0x029d, B:131:0x02a5, B:133:0x02ab, B:134:0x02af, B:136:0x02b5, B:167:0x0374, B:168:0x0386, B:124:0x0285), top: B:285:0x01f0 }] */
    /* JADX WARN: Code duplicated, block: B:142:0x0305 A[Catch: all -> 0x039a, TryCatch #28 {all -> 0x039a, blocks: (B:118:0x01f0, B:120:0x023a, B:121:0x0246, B:123:0x024c, B:126:0x0291, B:128:0x0297, B:137:0x02b8, B:139:0x02c0, B:140:0x02c3, B:142:0x0305, B:143:0x0309, B:146:0x0310, B:130:0x029d, B:131:0x02a5, B:133:0x02ab, B:134:0x02af, B:136:0x02b5, B:167:0x0374, B:168:0x0386, B:124:0x0285), top: B:285:0x01f0 }] */
    /* JADX WARN: Code duplicated, block: B:146:0x0310 A[Catch: all -> 0x039a, LOOP:2: B:143:0x0309->B:146:0x0310, LOOP_END, TRY_LEAVE, TryCatch #28 {all -> 0x039a, blocks: (B:118:0x01f0, B:120:0x023a, B:121:0x0246, B:123:0x024c, B:126:0x0291, B:128:0x0297, B:137:0x02b8, B:139:0x02c0, B:140:0x02c3, B:142:0x0305, B:143:0x0309, B:146:0x0310, B:130:0x029d, B:131:0x02a5, B:133:0x02ab, B:134:0x02af, B:136:0x02b5, B:167:0x0374, B:168:0x0386, B:124:0x0285), top: B:285:0x01f0 }] */
    /* JADX WARN: Code duplicated, block: B:162:0x035e  */
    /* JADX WARN: Code duplicated, block: B:166:0x036c  */
    /* JADX WARN: Code duplicated, block: B:168:0x0386 A[Catch: all -> 0x039a, LOOP:3: B:131:0x02a5->B:168:0x0386, LOOP_END, TRY_LEAVE, TryCatch #28 {all -> 0x039a, blocks: (B:118:0x01f0, B:120:0x023a, B:121:0x0246, B:123:0x024c, B:126:0x0291, B:128:0x0297, B:137:0x02b8, B:139:0x02c0, B:140:0x02c3, B:142:0x0305, B:143:0x0309, B:146:0x0310, B:130:0x029d, B:131:0x02a5, B:133:0x02ab, B:134:0x02af, B:136:0x02b5, B:167:0x0374, B:168:0x0386, B:124:0x0285), top: B:285:0x01f0 }] */
    /* JADX WARN: Code duplicated, block: B:172:0x039c A[LOOP:0: B:29:0x00bb->B:172:0x039c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:186:0x03c9  */
    /* JADX WARN: Code duplicated, block: B:187:0x03cb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:192:0x03d5 A[Catch: all -> 0x03d1, TryCatch #25 {all -> 0x03d1, blocks: (B:192:0x03d5, B:193:0x03d8, B:188:0x03cd), top: B:279:0x03cd }] */
    /* JADX WARN: Code duplicated, block: B:198:0x03df A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:200:0x03e5  */
    /* JADX WARN: Code duplicated, block: B:219:0x03ff A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:221:0x0405  */
    /* JADX WARN: Code duplicated, block: B:230:0x041c A[REMOVE] */
    /* JADX WARN: Code duplicated, block: B:236:0x03e1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:238:0x01b2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:246:0x0401 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:248:0x0331 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:254:0x03f4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:264:0x01b7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:277:0x01c5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:279:0x03cd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:281:0x0351 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:289:0x01b0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:299:? A[Catch: all -> 0x03d1, SYNTHETIC, TRY_LEAVE, TryCatch #25 {all -> 0x03d1, blocks: (B:192:0x03d5, B:193:0x03d8, B:188:0x03cd), top: B:279:0x03cd }] */
    /* JADX WARN: Code duplicated, block: B:300:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:302:? A[Catch: all -> 0x03f8, SYNTHETIC, TRY_LEAVE, TryCatch #12 {all -> 0x03f8, blocks: (B:211:0x03f4, B:212:0x03f7), top: B:254:0x03f4 }] */
    /* JADX WARN: Code duplicated, block: B:303:? A[RETURN, SYNTHETIC] */
    @Override // org.eclipse.jgit.api.GitCommand, java.util.concurrent.Callable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public org.eclipse.jgit.revwalk.RevCommit call() throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1064
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: org.eclipse.jgit.api.StashCreateCommand.call():org.eclipse.jgit.revwalk.RevCommit");
    }
}
