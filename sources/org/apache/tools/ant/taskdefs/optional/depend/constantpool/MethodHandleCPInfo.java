package org.apache.tools.ant.taskdefs.optional.depend.constantpool;

import java.io.DataInputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public class MethodHandleCPInfo extends ConstantPoolEntry {
    private ConstantPoolEntry reference;
    private int referenceIndex;
    private ReferenceKind referenceKind;

    public enum ReferenceKind {
        REF_getField,
        REF_getStatic,
        REF_putField,
        REF_putStatic,
        REF_invokeVirtual,
        REF_invokeStatic,
        REF_invokeSpecial,
        REF_newInvokeSpecial,
        REF_invokeInterface;

        public int value() {
            return ordinal() + 1;
        }
    }

    public MethodHandleCPInfo() {
        super(15, 1);
    }

    @Override // org.apache.tools.ant.taskdefs.optional.depend.constantpool.ConstantPoolEntry
    public void read(DataInputStream dataInputStream) throws IOException {
        this.referenceKind = ReferenceKind.values()[dataInputStream.readUnsignedByte() - 1];
        this.referenceIndex = dataInputStream.readUnsignedShort();
    }

    public String toString() {
        if (isResolved()) {
            return "MethodHandle : " + this.reference.toString();
        }
        return "MethodHandle : Reference kind = " + this.referenceKind + "Reference index = " + this.referenceIndex;
    }

    @Override // org.apache.tools.ant.taskdefs.optional.depend.constantpool.ConstantPoolEntry
    public void resolve(ConstantPool constantPool) {
        ConstantPoolEntry entry = constantPool.getEntry(this.referenceIndex);
        this.reference = entry;
        entry.resolve(constantPool);
        super.resolve(constantPool);
    }
}
