package org.eclipse.jgit.internal.storage.dfs;

import java.io.BufferedInputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;
import java.text.MessageFormat;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.CRC32;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;
import kotlin.UByte;
import org.eclipse.jgit.errors.CorruptObjectException;
import org.eclipse.jgit.errors.LargeObjectException;
import org.eclipse.jgit.errors.MissingObjectException;
import org.eclipse.jgit.errors.PackInvalidException;
import org.eclipse.jgit.errors.StoredObjectRepresentationNotAvailableException;
import org.eclipse.jgit.internal.JGitText;
import org.eclipse.jgit.internal.storage.file.PackBitmapIndex;
import org.eclipse.jgit.internal.storage.file.PackIndex;
import org.eclipse.jgit.internal.storage.file.PackReverseIndex;
import org.eclipse.jgit.internal.storage.pack.BinaryDelta;
import org.eclipse.jgit.internal.storage.pack.PackExt;
import org.eclipse.jgit.internal.storage.pack.PackOutputStream;
import org.eclipse.jgit.lib.AbbreviatedObjectId;
import org.eclipse.jgit.lib.AnyObjectId;
import org.eclipse.jgit.lib.ObjectId;
import org.eclipse.jgit.lib.ObjectLoader;
import org.eclipse.jgit.lib.Repository;
import org.eclipse.jgit.util.LongList;

/* JADX INFO: loaded from: classes3.dex */
public final class DfsPackFile extends BlockBasedFile {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int REC_SIZE = 28;
    private static final long REF_POSITION = 0;
    private volatile PackBitmapIndex bitmapIndex;
    private volatile LongList corruptObjects;
    private volatile PackIndex index;
    private final Object initLock;
    private volatile PackReverseIndex reverseIndex;

    static /* synthetic */ ReadableChannel lambda$3(ReadableChannel readableChannel) throws IOException {
        return readableChannel;
    }

    DfsPackFile(DfsBlockCache dfsBlockCache, DfsPackDescription dfsPackDescription) {
        super(dfsBlockCache, dfsPackDescription, PackExt.PACK);
        this.initLock = new Object();
        int blockSize = dfsPackDescription.getBlockSize(PackExt.PACK);
        if (blockSize > 0) {
            setBlockSize(blockSize);
        }
        long fileSize = dfsPackDescription.getFileSize(PackExt.PACK);
        this.length = fileSize <= 0 ? -1L : fileSize;
    }

    public DfsPackDescription getPackDescription() {
        return this.desc;
    }

    public boolean isIndexLoaded() {
        return this.index != null;
    }

    void setPackIndex(PackIndex packIndex) {
        this.cache.putRef(this.desc.getStreamKey(PackExt.INDEX), packIndex.getObjectCount() * ((long) 28), packIndex);
        this.index = packIndex;
    }

    public PackIndex getPackIndex(DfsReader dfsReader) throws IOException {
        return idx(dfsReader);
    }

    private PackIndex idx(final DfsReader dfsReader) throws IOException {
        if (this.index != null) {
            return this.index;
        }
        if (this.invalid) {
            throw new PackInvalidException(getFileName(), this.invalidatingCause);
        }
        Repository.getGlobalListenerList().dispatch(new BeforeDfsPackIndexLoadedEvent(this));
        synchronized (this.initLock) {
            if (this.index != null) {
                return this.index;
            }
            try {
                final DfsStreamKey streamKey = this.desc.getStreamKey(PackExt.INDEX);
                final AtomicBoolean atomicBoolean = new AtomicBoolean(true);
                DfsBlockCache.Ref orLoadRef = this.cache.getOrLoadRef(streamKey, 0L, new DfsBlockCache.RefLoader() { // from class: org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda3
                    @Override // org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.RefLoader
                    public final DfsBlockCache.Ref load() {
                        return this.f$0.m2165lambda$0$orgeclipsejgitinternalstoragedfsDfsPackFile(atomicBoolean, dfsReader, streamKey);
                    }
                });
                if (atomicBoolean.get()) {
                    dfsReader.stats.idxCacheHit++;
                }
                PackIndex packIndex = (PackIndex) orLoadRef.get();
                if (this.index == null && packIndex != null) {
                    this.index = packIndex;
                }
                return this.index;
            } catch (IOException e) {
                this.invalid = true;
                this.invalidatingCause = e;
                throw e;
            }
        }
    }

    /* JADX INFO: renamed from: lambda$0$org-eclipse-jgit-internal-storage-dfs-DfsPackFile, reason: not valid java name */
    /* synthetic */ DfsBlockCache.Ref m2165lambda$0$orgeclipsejgitinternalstoragedfsDfsPackFile(AtomicBoolean atomicBoolean, DfsReader dfsReader, DfsStreamKey dfsStreamKey) throws IOException {
        atomicBoolean.set(false);
        return loadPackIndex(dfsReader, dfsStreamKey);
    }

    final boolean isGarbage() {
        return this.desc.getPackSource() == DfsObjDatabase.PackSource.UNREACHABLE_GARBAGE;
    }

    PackBitmapIndex getBitmapIndex(final DfsReader dfsReader) throws IOException {
        if (this.invalid || isGarbage() || !this.desc.hasFileExt(PackExt.BITMAP_INDEX)) {
            return null;
        }
        if (this.bitmapIndex != null) {
            return this.bitmapIndex;
        }
        synchronized (this.initLock) {
            if (this.bitmapIndex != null) {
                return this.bitmapIndex;
            }
            final PackIndex packIndexIdx = idx(dfsReader);
            final PackReverseIndex reverseIdx = getReverseIdx(dfsReader);
            final DfsStreamKey streamKey = this.desc.getStreamKey(PackExt.BITMAP_INDEX);
            final AtomicBoolean atomicBoolean = new AtomicBoolean(true);
            DfsBlockCache.Ref orLoadRef = this.cache.getOrLoadRef(streamKey, 0L, new DfsBlockCache.RefLoader() { // from class: org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda2
                @Override // org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.RefLoader
                public final DfsBlockCache.Ref load() {
                    return this.f$0.m2166lambda$1$orgeclipsejgitinternalstoragedfsDfsPackFile(atomicBoolean, dfsReader, streamKey, packIndexIdx, reverseIdx);
                }
            });
            if (atomicBoolean.get()) {
                dfsReader.stats.bitmapCacheHit++;
            }
            PackBitmapIndex packBitmapIndex = (PackBitmapIndex) orLoadRef.get();
            if (this.bitmapIndex == null && packBitmapIndex != null) {
                this.bitmapIndex = packBitmapIndex;
            }
            return this.bitmapIndex;
        }
    }

    /* JADX INFO: renamed from: lambda$1$org-eclipse-jgit-internal-storage-dfs-DfsPackFile, reason: not valid java name */
    /* synthetic */ DfsBlockCache.Ref m2166lambda$1$orgeclipsejgitinternalstoragedfsDfsPackFile(AtomicBoolean atomicBoolean, DfsReader dfsReader, DfsStreamKey dfsStreamKey, PackIndex packIndex, PackReverseIndex packReverseIndex) throws IOException {
        atomicBoolean.set(false);
        return loadBitmapIndex(dfsReader, dfsStreamKey, packIndex, packReverseIndex);
    }

    PackReverseIndex getReverseIdx(final DfsReader dfsReader) throws IOException {
        if (this.reverseIndex != null) {
            return this.reverseIndex;
        }
        synchronized (this.initLock) {
            if (this.reverseIndex != null) {
                return this.reverseIndex;
            }
            final PackIndex packIndexIdx = idx(dfsReader);
            final DfsStreamKey.ForReverseIndex forReverseIndex = new DfsStreamKey.ForReverseIndex(this.desc.getStreamKey(PackExt.INDEX));
            final AtomicBoolean atomicBoolean = new AtomicBoolean(true);
            DfsBlockCache.Ref orLoadRef = this.cache.getOrLoadRef(forReverseIndex, 0L, new DfsBlockCache.RefLoader() { // from class: org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda1
                @Override // org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.RefLoader
                public final DfsBlockCache.Ref load() {
                    return this.f$0.m2167lambda$2$orgeclipsejgitinternalstoragedfsDfsPackFile(atomicBoolean, dfsReader, forReverseIndex, packIndexIdx);
                }
            });
            if (atomicBoolean.get()) {
                dfsReader.stats.ridxCacheHit++;
            }
            PackReverseIndex packReverseIndex = (PackReverseIndex) orLoadRef.get();
            if (this.reverseIndex == null && packReverseIndex != null) {
                this.reverseIndex = packReverseIndex;
            }
            return this.reverseIndex;
        }
    }

    /* JADX INFO: renamed from: lambda$2$org-eclipse-jgit-internal-storage-dfs-DfsPackFile, reason: not valid java name */
    /* synthetic */ DfsBlockCache.Ref m2167lambda$2$orgeclipsejgitinternalstoragedfsDfsPackFile(AtomicBoolean atomicBoolean, DfsReader dfsReader, DfsStreamKey dfsStreamKey, PackIndex packIndex) throws IOException {
        atomicBoolean.set(false);
        return loadReverseIdx(dfsReader, dfsStreamKey, packIndex);
    }

    public boolean hasObject(DfsReader dfsReader, AnyObjectId anyObjectId) throws IOException {
        long jFindOffset = idx(dfsReader).findOffset(anyObjectId);
        return 0 < jFindOffset && !isCorrupt(jFindOffset);
    }

    ObjectLoader get(DfsReader dfsReader, AnyObjectId anyObjectId) throws IOException {
        long jFindOffset = idx(dfsReader).findOffset(anyObjectId);
        if (0 >= jFindOffset || isCorrupt(jFindOffset)) {
            return null;
        }
        return load(dfsReader, jFindOffset);
    }

    long findOffset(DfsReader dfsReader, AnyObjectId anyObjectId) throws IOException {
        return idx(dfsReader).findOffset(anyObjectId);
    }

    void resolve(DfsReader dfsReader, Set<ObjectId> set, AbbreviatedObjectId abbreviatedObjectId, int i) throws IOException {
        idx(dfsReader).resolve(set, abbreviatedObjectId, i);
    }

    long getObjectCount(DfsReader dfsReader) throws IOException {
        return idx(dfsReader).getObjectCount();
    }

    private byte[] decompress(long j, int i, DfsReader dfsReader) throws DataFormatException, IOException {
        try {
            byte[] bArr = new byte[i];
            if (dfsReader.inflate(this, j, bArr, false) == i) {
                return bArr;
            }
            throw new EOFException(MessageFormat.format(JGitText.get().shortCompressedStreamAt, Long.valueOf(j)));
        } catch (OutOfMemoryError unused) {
            return null;
        }
    }

    void copyPackAsIs(PackOutputStream packOutputStream, DfsReader dfsReader) throws IOException {
        if (this.length == -1) {
            dfsReader.pin(this, 0L);
            dfsReader.unpin();
        }
        Throwable th = null;
        try {
            ReadableChannel readableChannelOpenFile = dfsReader.db.openFile(this.desc, PackExt.PACK);
            try {
                int streamPackBufferSize = dfsReader.getOptions().getStreamPackBufferSize();
                if (streamPackBufferSize > 0) {
                    readableChannelOpenFile.setReadAheadBytes(streamPackBufferSize);
                }
                if (this.cache.shouldCopyThroughCache(this.length)) {
                    copyPackThroughCache(packOutputStream, dfsReader, readableChannelOpenFile);
                } else {
                    copyPackBypassCache(packOutputStream, readableChannelOpenFile);
                }
            } finally {
                if (readableChannelOpenFile != null) {
                    readableChannelOpenFile.close();
                }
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

    private void copyPackThroughCache(PackOutputStream packOutputStream, DfsReader dfsReader, final ReadableChannel readableChannel) throws IOException {
        long j = this.length - 32;
        long j2 = 12;
        while (0 < j) {
            DfsBlock orLoad = this.cache.getOrLoad(this, j2, dfsReader, new DfsBlockCache.ReadableChannelSupplier() { // from class: org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda0
                @Override // org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.ReadableChannelSupplier
                public final ReadableChannel get() {
                    return DfsPackFile.lambda$3(readableChannel);
                }
            });
            int i = (int) (j2 - orLoad.start);
            if (orLoad.size() <= i) {
                throw packfileIsTruncated();
            }
            int iMin = (int) Math.min(orLoad.size() - i, j);
            orLoad.write(packOutputStream, j2, iMin);
            long j3 = iMin;
            j2 += j3;
            j -= j3;
        }
    }

    private long copyPackBypassCache(PackOutputStream packOutputStream, ReadableChannel readableChannel) throws IOException {
        ByteBuffer byteBufferNewCopyBuffer = newCopyBuffer(packOutputStream, readableChannel);
        long j = this.length - 32;
        long j2 = 12;
        boolean z = false;
        while (0 < j) {
            DfsBlock dfsBlock = (DfsBlock) this.cache.get(this.key, alignToBlock(j2));
            if (dfsBlock != null) {
                int i = (int) (j2 - dfsBlock.start);
                if (dfsBlock.size() <= i) {
                    throw packfileIsTruncated();
                }
                int iMin = (int) Math.min(dfsBlock.size() - i, j);
                dfsBlock.write(packOutputStream, j2, iMin);
                long j3 = iMin;
                j2 += j3;
                j -= j3;
                readableChannel.position(j2);
            } else {
                int i2 = z ? 0 : 12;
                byteBufferNewCopyBuffer.position(0);
                int i3 = read(readableChannel, byteBufferNewCopyBuffer);
                if (i3 <= i2) {
                    throw packfileIsTruncated();
                }
                int iMin2 = (int) Math.min(i3 - i2, j);
                packOutputStream.write(byteBufferNewCopyBuffer.array(), i2, iMin2);
                long j4 = iMin2;
                j2 += j4;
                j -= j4;
            }
            z = true;
        }
        return j2;
    }

    private ByteBuffer newCopyBuffer(PackOutputStream packOutputStream, ReadableChannel readableChannel) {
        int iBlockSize = blockSize(readableChannel);
        byte[] copyBuffer = packOutputStream.getCopyBuffer();
        if (iBlockSize > copyBuffer.length) {
            copyBuffer = new byte[iBlockSize];
        }
        return ByteBuffer.wrap(copyBuffer, 0, iBlockSize);
    }

    /* JADX WARN: Code duplicated, block: B:103:0x0242 A[LOOP:2: B:100:0x023d->B:103:0x0242, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:105:0x0271  */
    /* JADX WARN: Code duplicated, block: B:115:0x02aa  */
    /* JADX WARN: Code duplicated, block: B:117:0x02c4  */
    /* JADX WARN: Code duplicated, block: B:147:0x02c7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x021e  */
    /* JADX WARN: Code duplicated, block: B:96:0x022d  */
    /* JADX WARN: Code duplicated, block: B:98:0x0239 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:99:0x023b  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r28v0 */
    /* JADX WARN: Type inference failed for: r28v1 */
    /* JADX WARN: Type inference failed for: r28v2 */
    /* JADX WARN: Type inference failed for: r28v3 */
    /* JADX WARN: Type inference failed for: r28v4 */
    /* JADX WARN: Type inference failed for: r28v5 */
    /* JADX WARN: Type inference failed for: r28v6 */
    /* JADX WARN: Type inference failed for: r30v0, types: [long] */
    /* JADX WARN: Type inference failed for: r30v1 */
    /* JADX WARN: Type inference failed for: r6v10 */
    /* JADX WARN: Type inference failed for: r6v11 */
    /* JADX WARN: Type inference failed for: r6v13 */
    /* JADX WARN: Type inference failed for: r6v14, types: [long] */
    /* JADX WARN: Type inference failed for: r6v25 */
    /* JADX WARN: Type inference failed for: r6v8, types: [long] */
    /* JADX WARN: Type inference failed for: r8v12 */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v18 */
    /* JADX WARN: Type inference failed for: r8v20 */
    /* JADX WARN: Type inference failed for: r8v21 */
    /* JADX WARN: Type inference failed for: r8v22 */
    /* JADX WARN: Type inference failed for: r8v23, types: [long] */
    /* JADX WARN: Type inference failed for: r8v24, types: [org.eclipse.jgit.internal.storage.dfs.DfsObjectToPack] */
    /* JADX WARN: Type inference failed for: r8v28 */
    /* JADX WARN: Type inference failed for: r8v29 */
    /* JADX WARN: Type inference failed for: r8v3 */
    /* JADX WARN: Type inference failed for: r8v30 */
    /* JADX WARN: Type inference failed for: r8v4 */
    /* JADX WARN: Type inference failed for: r8v5, types: [org.eclipse.jgit.internal.storage.dfs.DfsObjectToPack, org.eclipse.jgit.internal.storage.pack.ObjectToPack] */
    /* JADX WARN: Type inference failed for: r8v6, types: [org.eclipse.jgit.internal.storage.pack.ObjectToPack] */
    /* JADX WARN: Type inference failed for: r9v10 */
    /* JADX WARN: Type inference failed for: r9v11, types: [long] */
    /* JADX WARN: Type inference failed for: r9v22 */
    /* JADX WARN: Type inference failed for: r9v23 */
    /* JADX WARN: Type inference failed for: r9v7 */
    /* JADX WARN: Type inference failed for: r9v8, types: [long] */
    void copyAsIs(PackOutputStream packOutputStream, DfsObjectToPack dfsObjectToPack, boolean z, DfsReader dfsReader) throws StoredObjectRepresentationNotAvailableException, IOException {
        int i;
        ?? r8;
        long jFindCRC32;
        long j;
        ?? r28;
        DfsBlock dfsBlock;
        DfsObjectToPack dfsObjectToPack2;
        long j2;
        ?? r29;
        CRC32 crc32;
        long j3;
        long j4;
        long j5;
        ?? r6;
        long j6;
        ?? r9;
        int iMin;
        CRC32 crc33;
        long j7;
        ?? r10;
        ?? r11;
        int i2;
        DfsPackFile dfsPackFile = this;
        DfsObjectToPack dfsObjectToPack3 = dfsObjectToPack;
        CRC32 crc34 = z ? new CRC32() : null;
        CRC32 crc35 = z ? new CRC32() : null;
        byte[] copyBuffer = packOutputStream.getCopyBuffer();
        try {
            readFully(dfsObjectToPack3.offset, copyBuffer, 0, 20, dfsReader);
            int i3 = 0;
            int i4 = copyBuffer[0] & UByte.MAX_VALUE;
            int i5 = (i4 >> 4) & 7;
            int i6 = 4;
            long j8 = i4 & 15;
            int i7 = 1;
            while ((i4 & 128) != 0) {
                int i8 = i7;
                int i9 = copyBuffer[i8] & UByte.MAX_VALUE;
                j8 = (((long) (i9 & 127)) << i6) + j8;
                i6 += 7;
                dfsObjectToPack3 = dfsObjectToPack3;
                dfsPackFile = dfsPackFile;
                i7 = i8 + 1;
                crc35 = crc35;
                i4 = i9;
                i3 = 0;
            }
            if (i5 == 6) {
                while (true) {
                    i2 = i7 + 1;
                    if ((copyBuffer[i7] & UByte.MAX_VALUE & 128) == 0) {
                        break;
                    } else {
                        i7 = i2;
                    }
                }
                if (z) {
                    crc34.update(copyBuffer, i3, i2);
                    crc35.update(copyBuffer, i3, i2);
                }
                i = i2;
            } else if (i5 == 7) {
                if (z) {
                    crc34.update(copyBuffer, i3, i7);
                    crc35.update(copyBuffer, i3, i7);
                }
                int i10 = i7;
                readFully(dfsObjectToPack3.offset + ((long) i7), copyBuffer, 0, 20, dfsReader);
                if (z) {
                    crc34.update(copyBuffer, i3, 20);
                    crc35.update(copyBuffer, i3, 20);
                }
                i = i10 + 20;
            } else {
                int i11 = i7;
                if (z) {
                    crc34.update(copyBuffer, i3, i11);
                    crc35.update(copyBuffer, i3, i11);
                }
                i = i11;
            }
            long j9 = dfsObjectToPack3.offset + ((long) i);
            long j10 = dfsObjectToPack3.length;
            long j11 = j9;
            try {
                DfsBlock dfsBlockQuickCopy = dfsReader.quickCopy(this, j9, j10);
                if (z) {
                    try {
                        if (dfsPackFile.idx(dfsReader).hasCRC32Support()) {
                            jFindCRC32 = dfsPackFile.idx(dfsReader).findCRC32(dfsObjectToPack3);
                            if (dfsBlockQuickCopy != null) {
                                j = j10;
                                dfsBlockQuickCopy.crc32(crc34, j11, (int) j);
                            } else {
                                j = j10;
                                long j12 = j;
                                long j13 = j11;
                                while (j12 > 0) {
                                    int iMin2 = (int) Math.min(j12, copyBuffer.length);
                                    readFully(j13, copyBuffer, 0, iMin2, dfsReader);
                                    crc34.update(copyBuffer, 0, iMin2);
                                    long j14 = iMin2;
                                    j13 += j14;
                                    j12 -= j14;
                                    j = j;
                                    dfsBlockQuickCopy = dfsBlockQuickCopy;
                                    dfsPackFile = this;
                                    dfsObjectToPack3 = dfsObjectToPack;
                                }
                            }
                            if (crc34.getValue() != jFindCRC32) {
                                dfsPackFile.setCorrupt(dfsObjectToPack3.offset);
                                throw new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(dfsObjectToPack3.offset), getFileName()));
                            }
                            r28 = j;
                            dfsBlock = dfsBlockQuickCopy;
                            dfsObjectToPack2 = dfsObjectToPack3;
                            j2 = j11;
                            throw new StoredObjectRepresentationNotAvailableException(r8, e);
                        }
                        long j15 = jFindCRC32;
                        crc32 = crc35;
                        j3 = j15;
                        r29 = r28;
                        if (dfsBlock != null) {
                            packOutputStream.writeHeader(dfsObjectToPack2, j8);
                            dfsBlock.write(packOutputStream, j2, (int) r29);
                            return;
                        }
                        j4 = j8;
                        j5 = j2;
                        r6 = r29;
                        if (r6 <= copyBuffer.length) {
                            if (!z) {
                                j7 = j5;
                                r10 = r6;
                                r6 = r6;
                                while (r10 > 0) {
                                    int iMin3 = (int) Math.min((long) r10, copyBuffer.length);
                                    readFully(j7, copyBuffer, 0, iMin3, dfsReader);
                                    long j16 = iMin3;
                                    j7 += j16;
                                    r6 = r6;
                                    r10 -= j16;
                                }
                            }
                            packOutputStream.writeHeader(dfsObjectToPack2, j4);
                            packOutputStream.write(copyBuffer, 0, (int) r6);
                            return;
                        }
                        packOutputStream.writeHeader(dfsObjectToPack2, j4);
                        j6 = j5;
                        r9 = r6;
                        while (r9 > 0) {
                            iMin = (int) Math.min((long) r9, copyBuffer.length);
                            long j17 = j3;
                            readFully(j6, copyBuffer, 0, iMin, dfsReader);
                            crc33 = crc32;
                            if (z) {
                                crc33.update(copyBuffer, 0, iMin);
                            }
                            packOutputStream.write(copyBuffer, 0, iMin);
                            long j18 = iMin;
                            j6 += j18;
                            crc32 = crc33;
                            j3 = j17;
                            r9 -= j18;
                        }
                        if (!z && crc32.getValue() != j3) {
                            throw new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(dfsObjectToPack2.offset), getFileName()));
                        }
                    } catch (IOException e) {
                        e = e;
                        r8 = dfsObjectToPack;
                        throw new StoredObjectRepresentationNotAvailableException(r8, e);
                    } catch (DataFormatException e2) {
                        e = e2;
                        r8 = dfsObjectToPack;
                        setCorrupt(r8.offset);
                        throw new StoredObjectRepresentationNotAvailableException(r8, new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(r8.offset), getFileName()), e));
                    }
                }
                dfsBlock = dfsBlockQuickCopy;
                long j19 = j10;
                if (z) {
                    Inflater inflater = dfsReader.inflater();
                    byte[] bArr = new byte[1024];
                    try {
                        try {
                            if (dfsBlock != null) {
                                dfsBlock.check(inflater, bArr, j11, (int) j19);
                                r11 = j19;
                            } else {
                                long j20 = j19;
                                long j21 = j11;
                                r8 = j19;
                                while (true) {
                                    r11 = r8;
                                    if (j20 <= 0) {
                                        break;
                                    }
                                    try {
                                        ?? r210 = r8;
                                        Inflater inflater2 = inflater;
                                        int iMin4 = (int) Math.min(j20, copyBuffer.length);
                                        long j22 = j20;
                                        byte[] bArr2 = bArr;
                                        CRC32 crc36 = crc35;
                                        long j23 = j11;
                                        readFully(j21, copyBuffer, 0, iMin4, dfsReader);
                                        crc34.update(copyBuffer, 0, iMin4);
                                        inflater2.setInput(copyBuffer, 0, iMin4);
                                        for (int i12 = 0; inflater2.inflate(bArr2, i12, 1024) > 0; i12 = 0) {
                                        }
                                        long j24 = iMin4;
                                        j21 += j24;
                                        j20 = j22 - j24;
                                        bArr = bArr2;
                                        inflater = inflater2;
                                        crc35 = crc36;
                                        j11 = j23;
                                        r8 = r210;
                                    } catch (IOException e3) {
                                        e = e3;
                                    } catch (DataFormatException e4) {
                                        e = e4;
                                        setCorrupt(r8.offset);
                                        throw new StoredObjectRepresentationNotAvailableException(r8, new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(r8.offset), getFileName()), e));
                                    }
                                }
                                if (inflater.finished() || inflater.getBytesRead() != r11) {
                                    r8 = dfsObjectToPack;
                                    setCorrupt(r8.offset);
                                    throw new EOFException(MessageFormat.format(JGitText.get().shortCompressedStreamAt, Long.valueOf(r8.offset)));
                                }
                                jFindCRC32 = crc34.getValue();
                                r28 = r11;
                                j2 = j11;
                                dfsObjectToPack2 = dfsObjectToPack;
                                long j110 = jFindCRC32;
                                crc32 = crc35;
                                j3 = j110;
                                r29 = r28;
                            }
                            setCorrupt(r8.offset);
                            throw new EOFException(MessageFormat.format(JGitText.get().shortCompressedStreamAt, Long.valueOf(r8.offset)));
                        } catch (IOException e5) {
                            e = e5;
                        } catch (DataFormatException e6) {
                            e = e6;
                            setCorrupt(r8.offset);
                            throw new StoredObjectRepresentationNotAvailableException(r8, new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(r8.offset), getFileName()), e));
                        }
                        if (inflater.finished()) {
                        }
                        r8 = dfsObjectToPack;
                    } catch (IOException e7) {
                        e = e7;
                        r8 = dfsObjectToPack;
                    } catch (DataFormatException e8) {
                        e = e8;
                        r8 = dfsObjectToPack;
                        setCorrupt(r8.offset);
                        throw new StoredObjectRepresentationNotAvailableException(r8, new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(r8.offset), getFileName()), e));
                    }
                } else {
                    r29 = j19;
                    crc32 = crc35;
                    j2 = j11;
                    dfsObjectToPack2 = dfsObjectToPack;
                    j3 = -1;
                }
                if (dfsBlock != null) {
                    packOutputStream.writeHeader(dfsObjectToPack2, j8);
                    dfsBlock.write(packOutputStream, j2, (int) r29);
                    return;
                }
                j4 = j8;
                j5 = j2;
                r6 = r29;
                if (r6 <= copyBuffer.length) {
                    if (!z) {
                        j7 = j5;
                        r10 = r6;
                        r6 = r6;
                        while (r10 > 0) {
                            int iMin5 = (int) Math.min((long) r10, copyBuffer.length);
                            readFully(j7, copyBuffer, 0, iMin5, dfsReader);
                            long j111 = iMin5;
                            j7 += j111;
                            r6 = r6;
                            r10 -= j111;
                        }
                    }
                    packOutputStream.writeHeader(dfsObjectToPack2, j4);
                    packOutputStream.write(copyBuffer, 0, (int) r6);
                    return;
                }
                packOutputStream.writeHeader(dfsObjectToPack2, j4);
                j6 = j5;
                r9 = r6;
                while (r9 > 0) {
                    iMin = (int) Math.min((long) r9, copyBuffer.length);
                    long j112 = j3;
                    readFully(j6, copyBuffer, 0, iMin, dfsReader);
                    crc33 = crc32;
                    if (z) {
                        crc33.update(copyBuffer, 0, iMin);
                    }
                    packOutputStream.write(copyBuffer, 0, iMin);
                    long j113 = iMin;
                    j6 += j113;
                    crc32 = crc33;
                    j3 = j112;
                    r9 -= j113;
                }
                if (!z) {
                }
            } catch (IOException e9) {
                e = e9;
                r8 = dfsObjectToPack3;
            } catch (DataFormatException e10) {
                e = e10;
                r8 = dfsObjectToPack3;
            }
        } catch (IOException e11) {
            throw new StoredObjectRepresentationNotAvailableException(dfsObjectToPack3, e11);
        }
    }

    private IOException packfileIsTruncated() {
        this.invalid = true;
        IOException iOException = new IOException(MessageFormat.format(JGitText.get().packfileIsTruncated, getFileName()));
        this.invalidatingCause = iOException;
        return iOException;
    }

    private void readFully(long j, byte[] bArr, int i, int i2, DfsReader dfsReader) throws IOException {
        while (i2 > 0) {
            int iCopy = dfsReader.copy(this, j, bArr, i, i2);
            if (iCopy == 0) {
                throw new EOFException();
            }
            j += (long) iCopy;
            i += iCopy;
            i2 -= iCopy;
        }
    }

    ObjectLoader load(DfsReader dfsReader, long j) throws IOException {
        long j2;
        byte[] bArrDecompress;
        byte[] bArrDecompress2;
        boolean z;
        int i;
        long jFindDeltaBase;
        Delta delta;
        DfsPackFile dfsPackFile = this;
        int i2 = 2;
        char c = 0;
        try {
            byte[] bArr = dfsReader.tempId;
            j2 = j;
            Delta delta2 = null;
            while (true) {
                try {
                    readFully(j2, bArr, 0, 20, dfsReader);
                    int i3 = bArr[c] & UByte.MAX_VALUE;
                    int i4 = (i3 >> 4) & 7;
                    long j3 = i3 & 15;
                    int i5 = 4;
                    int i6 = 1;
                    while ((i3 & 128) != 0) {
                        long j4 = j3;
                        int i7 = i6 + 1;
                        int i8 = bArr[i6] & UByte.MAX_VALUE;
                        long j5 = (((long) (i8 & 127)) << i5) + j4;
                        i5 += 7;
                        i6 = i7;
                        i3 = i8;
                        j3 = j5;
                        i2 = 2;
                        dfsPackFile = this;
                    }
                    if (i4 == 1 || i4 == i2 || i4 == 3 || i4 == 4) {
                        long j6 = j3;
                        if (delta2 == null) {
                            if (j6 < dfsReader.getStreamFileThreshold() && (bArrDecompress = dfsPackFile.decompress(j2 + ((long) i6), (int) j6, dfsReader)) != null) {
                                return new ObjectLoader.SmallObject(i4, bArrDecompress);
                            }
                            return new LargePackedWholeObject(i4, j6, j2, i6, this, dfsReader.db);
                        }
                        bArrDecompress2 = dfsPackFile.decompress(j2 + ((long) i6), (int) j6, dfsReader);
                        z = false;
                    } else if (i4 == 6) {
                        long j7 = j3;
                        int i9 = i6 + 1;
                        int i10 = bArr[i6] & UByte.MAX_VALUE;
                        long j8 = i10 & 127;
                        while (true) {
                            i = i9;
                            if ((i10 & 128) == 0) {
                                break;
                            }
                            i9 = i + 1;
                            i10 = bArr[i] & UByte.MAX_VALUE;
                            j8 = ((j8 + 1) << 7) + ((long) (i10 & 127));
                        }
                        jFindDeltaBase = j2 - j8;
                        delta = new Delta(delta2, j2, (int) j7, i, jFindDeltaBase);
                        if (j7 != delta.deltaSize) {
                            delta2 = delta;
                            i4 = -1;
                            z = false;
                            bArrDecompress2 = null;
                        } else {
                            DeltaBaseCache.Entry entry = dfsReader.getDeltaBaseCache().get(dfsPackFile.key, jFindDeltaBase);
                            if (entry != null) {
                                i4 = entry.type;
                                bArrDecompress2 = entry.data;
                                delta2 = delta;
                                z = true;
                            } else {
                                j2 = jFindDeltaBase;
                                delta2 = delta;
                                i2 = 2;
                                c = 0;
                            }
                        }
                    } else if (i4 == 7) {
                        long j9 = j3;
                        readFully(j2 + ((long) i6), bArr, 0, 20, dfsReader);
                        jFindDeltaBase = dfsPackFile.findDeltaBase(dfsReader, ObjectId.fromRaw(bArr));
                        delta = new Delta(delta2, j2, (int) j9, i6 + 20, jFindDeltaBase);
                        if (j9 != delta.deltaSize) {
                            delta2 = delta;
                            i4 = -1;
                            z = false;
                            bArrDecompress2 = null;
                        } else {
                            DeltaBaseCache.Entry entry2 = dfsReader.getDeltaBaseCache().get(dfsPackFile.key, jFindDeltaBase);
                            if (entry2 != null) {
                                i4 = entry2.type;
                                bArrDecompress2 = entry2.data;
                                delta2 = delta;
                                z = true;
                            } else {
                                j2 = jFindDeltaBase;
                                delta2 = delta;
                                i2 = 2;
                                c = 0;
                            }
                        }
                    } else {
                        throw new IOException(MessageFormat.format(JGitText.get().unknownObjectType, Integer.valueOf(i4)));
                    }
                    if (bArrDecompress2 == null) {
                        throw new LargeObjectException();
                    }
                    boolean z2 = z;
                    while (true) {
                        if (z2) {
                            z2 = false;
                        } else if (delta2.next == null) {
                            dfsReader.getDeltaBaseCache().put(dfsPackFile.key, delta2.basePos, i4, bArrDecompress2);
                        }
                        long j10 = delta2.deltaPos;
                        try {
                            byte[] bArrDecompress3 = dfsPackFile.decompress(((long) delta2.hdrLen) + j10, delta2.deltaSize, dfsReader);
                            if (bArrDecompress3 == null) {
                                throw new LargeObjectException();
                            }
                            long resultSize = BinaryDelta.getResultSize(bArrDecompress3);
                            if (2147483647L <= resultSize) {
                                throw new LargeObjectException.ExceedsByteArrayLimit();
                            }
                            try {
                                byte[] bArr2 = new byte[(int) resultSize];
                                BinaryDelta.apply(bArrDecompress2, bArrDecompress3, bArr2);
                                delta2 = delta2.next;
                                if (delta2 == null) {
                                    return new ObjectLoader.SmallObject(i4, bArr2);
                                }
                                bArrDecompress2 = bArr2;
                            } catch (OutOfMemoryError e) {
                                throw new LargeObjectException.OutOfMemory(e);
                            }
                        } catch (DataFormatException e2) {
                            e = e2;
                            j2 = j10;
                            throw new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(j2), getFileName()), e);
                        }
                    }
                } catch (DataFormatException e3) {
                    e = e3;
                }
            }
        } catch (DataFormatException e4) {
            e = e4;
            j2 = j;
        }
    }

    private long findDeltaBase(DfsReader dfsReader, ObjectId objectId) throws IOException {
        long jFindOffset = idx(dfsReader).findOffset(objectId);
        if (jFindOffset >= 0) {
            return jFindOffset;
        }
        throw new MissingObjectException(objectId, JGitText.get().missingDeltaBase);
    }

    private static class Delta {
        final long basePos;
        final long deltaPos;
        final int deltaSize;
        final int hdrLen;
        final Delta next;

        Delta(Delta delta, long j, int i, int i2, long j2) {
            this.next = delta;
            this.deltaPos = j;
            this.deltaSize = i;
            this.hdrLen = i2;
            this.basePos = j2;
        }
    }

    byte[] getDeltaHeader(DfsReader dfsReader, long j) throws DataFormatException, IOException {
        byte[] bArr = new byte[32];
        dfsReader.inflate(this, j, bArr, true);
        return bArr;
    }

    int getObjectType(DfsReader dfsReader, long j) throws IOException {
        int i;
        byte[] bArr = dfsReader.tempId;
        while (true) {
            readFully(j, bArr, 0, 20, dfsReader);
            int i2 = bArr[0] & UByte.MAX_VALUE;
            i = (i2 >> 4) & 7;
            int i3 = 1;
            if (i == 1 || i == 2 || i == 3 || i == 4) {
                break;
            }
            if (i == 6) {
                while ((i2 & 128) != 0) {
                    i2 = bArr[i3] & UByte.MAX_VALUE;
                    i3++;
                }
                int i4 = i3 + 1;
                int i5 = bArr[i3] & UByte.MAX_VALUE;
                long j2 = i5 & 127;
                while ((i5 & 128) != 0) {
                    int i6 = i4 + 1;
                    int i7 = bArr[i4] & UByte.MAX_VALUE;
                    j2 = ((j2 + 1) << 7) + ((long) (i7 & 127));
                    i5 = i7;
                    i4 = i6;
                }
                j -= j2;
            } else if (i == 7) {
                while ((i2 & 128) != 0) {
                    i2 = bArr[i3] & UByte.MAX_VALUE;
                    i3++;
                }
                readFully(j + ((long) i3), bArr, 0, 20, dfsReader);
                j = findDeltaBase(dfsReader, ObjectId.fromRaw(bArr));
            } else {
                throw new IOException(MessageFormat.format(JGitText.get().unknownObjectType, Integer.valueOf(i)));
            }
        }
        return i;
    }

    long getObjectSize(DfsReader dfsReader, AnyObjectId anyObjectId) throws IOException {
        long jFindOffset = idx(dfsReader).findOffset(anyObjectId);
        if (0 < jFindOffset) {
            return getObjectSize(dfsReader, jFindOffset);
        }
        return -1L;
    }

    long getObjectSize(DfsReader dfsReader, long j) throws IOException {
        long j2;
        byte[] bArr = dfsReader.tempId;
        readFully(j, bArr, 0, 20, dfsReader);
        int i = bArr[0] & UByte.MAX_VALUE;
        int i2 = (i >> 4) & 7;
        long j3 = i & 15;
        int i3 = 4;
        int i4 = 1;
        while ((i & 128) != 0) {
            int i5 = i4 + 1;
            int i6 = bArr[i4] & UByte.MAX_VALUE;
            j3 += ((long) (i6 & 127)) << i3;
            i3 += 7;
            i4 = i5;
            i = i6;
        }
        if (i2 == 1 || i2 == 2 || i2 == 3 || i2 == 4) {
            return j3;
        }
        if (i2 == 6) {
            int i7 = i4 + 1;
            int i8 = bArr[i4] & UByte.MAX_VALUE;
            while ((i8 & 128) != 0) {
                i8 = bArr[i7] & UByte.MAX_VALUE;
                i7++;
            }
            j2 = j + ((long) i7);
        } else {
            if (i2 != 7) {
                throw new IOException(MessageFormat.format(JGitText.get().unknownObjectType, Integer.valueOf(i2)));
            }
            j2 = j + ((long) i4) + 20;
        }
        try {
            return BinaryDelta.getResultSize(getDeltaHeader(dfsReader, j2));
        } catch (DataFormatException e) {
            throw new CorruptObjectException(MessageFormat.format(JGitText.get().objectAtHasBadZlibStream, Long.valueOf(j), getFileName()), e);
        }
    }

    void representation(DfsObjectRepresentation dfsObjectRepresentation, long j, DfsReader dfsReader, PackReverseIndex packReverseIndex) throws IOException {
        dfsObjectRepresentation.offset = j;
        byte[] bArr = dfsReader.tempId;
        readFully(j, bArr, 0, 20, dfsReader);
        int i = bArr[0] & UByte.MAX_VALUE;
        int i2 = (i >> 4) & 7;
        int i3 = 1;
        while ((i & 128) != 0) {
            int i4 = i3 + 1;
            int i5 = bArr[i3] & UByte.MAX_VALUE;
            i3 = i4;
            i = i5;
        }
        long jFindNextOffset = packReverseIndex.findNextOffset(j, this.length - 20) - j;
        if (i2 == 1 || i2 == 2 || i2 == 3 || i2 == 4) {
            dfsObjectRepresentation.format = 1;
            dfsObjectRepresentation.baseId = null;
            dfsObjectRepresentation.length = jFindNextOffset - ((long) i3);
            return;
        }
        if (i2 != 6) {
            if (i2 == 7) {
                long j2 = i3;
                readFully(j + j2, bArr, 0, 20, dfsReader);
                dfsObjectRepresentation.format = 0;
                dfsObjectRepresentation.baseId = ObjectId.fromRaw(bArr);
                dfsObjectRepresentation.length = (jFindNextOffset - j2) - 20;
                return;
            }
            throw new IOException(MessageFormat.format(JGitText.get().unknownObjectType, Integer.valueOf(i2)));
        }
        int i6 = i3 + 1;
        int i7 = bArr[i3] & UByte.MAX_VALUE;
        long j3 = i7 & 127;
        while ((i7 & 128) != 0) {
            int i8 = i6 + 1;
            int i9 = bArr[i6] & UByte.MAX_VALUE;
            j3 = ((j3 + 1) << 7) + ((long) (i9 & 127));
            i7 = i9;
            i6 = i8;
        }
        dfsObjectRepresentation.format = 0;
        dfsObjectRepresentation.baseId = packReverseIndex.findObject(j - j3);
        dfsObjectRepresentation.length = jFindNextOffset - ((long) i6);
    }

    boolean isCorrupt(long j) {
        boolean zContains;
        LongList longList = this.corruptObjects;
        if (longList == null) {
            return false;
        }
        synchronized (longList) {
            zContains = longList.contains(j);
        }
        return zContains;
    }

    private void setCorrupt(long j) {
        LongList longList = this.corruptObjects;
        if (longList == null) {
            synchronized (this.initLock) {
                longList = this.corruptObjects;
                if (longList == null) {
                    longList = new LongList();
                    this.corruptObjects = longList;
                }
            }
        }
        synchronized (longList) {
            longList.add(j);
        }
    }

    private DfsBlockCache.Ref<PackIndex> loadPackIndex(DfsReader dfsReader, DfsStreamKey dfsStreamKey) throws IOException {
        try {
            dfsReader.stats.readIdx++;
            long jNanoTime = System.nanoTime();
            Throwable th = null;
            try {
                ReadableChannel readableChannelOpenFile = dfsReader.db.openFile(this.desc, PackExt.INDEX);
                try {
                    InputStream inputStreamNewInputStream = Channels.newInputStream(readableChannelOpenFile);
                    int iBlockSize = readableChannelOpenFile.blockSize();
                    if (iBlockSize > 0 && iBlockSize < 8192) {
                        iBlockSize *= 8192 / iBlockSize;
                    } else if (iBlockSize <= 0) {
                        iBlockSize = 8192;
                    }
                    PackIndex packIndex = PackIndex.read(new BufferedInputStream(inputStreamNewInputStream, iBlockSize));
                    dfsReader.stats.readIdxBytes += readableChannelOpenFile.position();
                    this.index = packIndex;
                    DfsBlockCache.Ref<PackIndex> ref = new DfsBlockCache.Ref<>(dfsStreamKey, 0L, 28 * packIndex.getObjectCount(), packIndex);
                    if (readableChannelOpenFile != null) {
                        readableChannelOpenFile.close();
                    }
                    dfsReader.stats.readIdxMicros += elapsedMicros(jNanoTime);
                    return ref;
                } catch (Throwable th2) {
                    if (readableChannelOpenFile == null) {
                        throw th2;
                    }
                    readableChannelOpenFile.close();
                    throw th2;
                }
            } catch (Throwable th3) {
                if (0 == 0) {
                    throw th3;
                }
                if (null == th3) {
                    throw null;
                }
                try {
                    th.addSuppressed(th3);
                    throw null;
                } catch (Throwable th4) {
                    dfsReader.stats.readIdxMicros += elapsedMicros(jNanoTime);
                    throw th4;
                }
                dfsReader.stats.readIdxMicros += elapsedMicros(jNanoTime);
                throw th4;
            }
        } catch (EOFException e) {
            throw new IOException(MessageFormat.format(DfsText.get().shortReadOfIndex, this.desc.getFileName(PackExt.INDEX)), e);
        } catch (IOException e2) {
            throw new IOException(MessageFormat.format(DfsText.get().cannotReadIndex, this.desc.getFileName(PackExt.INDEX)), e2);
        }
    }

    private DfsBlockCache.Ref<PackReverseIndex> loadReverseIdx(DfsReader dfsReader, DfsStreamKey dfsStreamKey, PackIndex packIndex) {
        dfsReader.stats.readReverseIdx++;
        long jNanoTime = System.nanoTime();
        PackReverseIndex packReverseIndex = new PackReverseIndex(packIndex);
        this.reverseIndex = packReverseIndex;
        dfsReader.stats.readReverseIdxMicros += elapsedMicros(jNanoTime);
        return new DfsBlockCache.Ref<>(dfsStreamKey, 0L, packIndex.getObjectCount() * 8, packReverseIndex);
    }

    private DfsBlockCache.Ref<PackBitmapIndex> loadBitmapIndex(DfsReader dfsReader, DfsStreamKey dfsStreamKey, PackIndex packIndex, PackReverseIndex packReverseIndex) throws IOException {
        dfsReader.stats.readBitmap++;
        long jNanoTime = System.nanoTime();
        Throwable th = null;
        try {
            ReadableChannel readableChannelOpenFile = dfsReader.db.openFile(this.desc, PackExt.BITMAP_INDEX);
            try {
                try {
                    InputStream inputStreamNewInputStream = Channels.newInputStream(readableChannelOpenFile);
                    int iBlockSize = readableChannelOpenFile.blockSize();
                    if (iBlockSize > 0 && iBlockSize < 8192) {
                        iBlockSize *= 8192 / iBlockSize;
                    } else if (iBlockSize <= 0) {
                        iBlockSize = 8192;
                    }
                    PackBitmapIndex packBitmapIndex = PackBitmapIndex.read(new BufferedInputStream(inputStreamNewInputStream, iBlockSize), packIndex, packReverseIndex);
                    long jPosition = readableChannelOpenFile.position();
                    dfsReader.stats.readBitmapIdxBytes += jPosition;
                    dfsReader.stats.readBitmapIdxMicros += elapsedMicros(jNanoTime);
                    this.bitmapIndex = packBitmapIndex;
                    DfsBlockCache.Ref<PackBitmapIndex> ref = new DfsBlockCache.Ref<>(dfsStreamKey, 0L, jPosition, packBitmapIndex);
                    if (readableChannelOpenFile != null) {
                        readableChannelOpenFile.close();
                    }
                    return ref;
                } catch (Throwable th2) {
                    dfsReader.stats.readBitmapIdxBytes += readableChannelOpenFile.position();
                    dfsReader.stats.readBitmapIdxMicros += elapsedMicros(jNanoTime);
                    throw th2;
                }
            } catch (Throwable th3) {
                if (readableChannelOpenFile == null) {
                    throw th3;
                }
                readableChannelOpenFile.close();
                throw th3;
            }
        } catch (Throwable th4) {
            if (0 == 0) {
                throw th4;
            }
            if (null == th4) {
                throw null;
            }
            try {
                th.addSuppressed(th4);
                throw null;
            } catch (EOFException e) {
                throw new IOException(MessageFormat.format(DfsText.get().shortReadOfIndex, this.desc.getFileName(PackExt.BITMAP_INDEX)), e);
            } catch (IOException e2) {
                throw new IOException(MessageFormat.format(DfsText.get().cannotReadIndex, this.desc.getFileName(PackExt.BITMAP_INDEX)), e2);
            }
        }
    }
}
