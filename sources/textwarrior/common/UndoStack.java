package textwarrior.common;

import java.util.LinkedList;

/* JADX INFO: loaded from: classes3.dex */
public class UndoStack {
    private TextBuffer _buf;
    private LinkedList<Command> _stack = new LinkedList<>();
    private boolean _isBatchEdit = false;
    private int _groupId = 0;
    private int _top = 0;
    long _lastEditTime = -1;

    public UndoStack(TextBuffer textBuffer) {
        this._buf = textBuffer;
    }

    public int undo() {
        if (!canUndo()) {
            return -1;
        }
        Command command = this._stack.get(this._top - 1);
        int i = command._group;
        while (true) {
            Command command2 = this._stack.get(this._top - 1);
            if (command2._group != i) {
                break;
            }
            command2.undo();
            this._top--;
            if (!canUndo()) {
                command = command2;
                break;
            }
            command = command2;
        }
        return command.findUndoPosition();
    }

    public int redo() {
        if (!canRedo()) {
            return -1;
        }
        Command command = this._stack.get(this._top);
        int i = command._group;
        while (true) {
            Command command2 = this._stack.get(this._top);
            if (command2._group != i) {
                break;
            }
            command2.redo();
            this._top++;
            if (!canRedo()) {
                command = command2;
                break;
            }
            command = command2;
        }
        return command.findRedoPosition();
    }

    public void captureInsert(int i, int i2, long j) {
        boolean z;
        if (canUndo()) {
            Command command = this._stack.get(this._top - 1);
            if ((command instanceof InsertCommand) && command.merge(i, i2, j)) {
                z = true;
            } else {
                command.recordData();
                z = false;
            }
        } else {
            z = false;
        }
        if (!z) {
            push(new InsertCommand(i, i2, this._groupId));
            if (!this._isBatchEdit) {
                this._groupId++;
            }
        }
        this._lastEditTime = j;
    }

    public void captureDelete(int i, int i2, long j) {
        boolean z;
        if (canUndo()) {
            Command command = this._stack.get(this._top - 1);
            if ((command instanceof DeleteCommand) && command.merge(i, i2, j)) {
                z = true;
            } else {
                command.recordData();
                z = false;
            }
        } else {
            z = false;
        }
        if (!z) {
            push(new DeleteCommand(i, i2, this._groupId));
            if (!this._isBatchEdit) {
                this._groupId++;
            }
        }
        this._lastEditTime = j;
    }

    private void push(Command command) {
        trimStack();
        this._top++;
        this._stack.add(command);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void trimStack() {
        while (this._stack.size() > this._top) {
            this._stack.removeLast();
        }
    }

    public final boolean canUndo() {
        return this._top > 0;
    }

    public final boolean canRedo() {
        return this._top < this._stack.size();
    }

    public boolean isBatchEdit() {
        return this._isBatchEdit;
    }

    public void beginBatchEdit() {
        this._isBatchEdit = true;
    }

    public void endBatchEdit() {
        this._isBatchEdit = false;
        this._groupId++;
    }

    private abstract class Command {
        public static final long MERGE_TIME = 1000000000;
        public String _data;
        public int _group;
        public int _length;
        public int _start;

        public abstract int findRedoPosition();

        public abstract int findUndoPosition();

        public abstract boolean merge(int i, int i2, long j);

        public abstract void recordData();

        public abstract void redo();

        public abstract void undo();

        private Command() {
        }
    }

    private class InsertCommand extends Command {
        public InsertCommand(int i, int i2, int i3) {
            super();
            this._start = i;
            this._length = i2;
            this._group = i3;
        }

        @Override // textwarrior.common.UndoStack.Command
        public boolean merge(int i, int i2, long j) {
            if (UndoStack.this._lastEditTime < 0 || j - UndoStack.this._lastEditTime >= Command.MERGE_TIME || i != this._start + this._length) {
                return false;
            }
            this._length += i2;
            UndoStack.this.trimStack();
            return true;
        }

        @Override // textwarrior.common.UndoStack.Command
        public void recordData() {
            this._data = UndoStack.this._buf.subSequence(this._start, this._length).toString();
        }

        @Override // textwarrior.common.UndoStack.Command
        public void undo() {
            if (this._data == null) {
                recordData();
                UndoStack.this._buf.shiftGapStart(-this._length);
            } else {
                UndoStack.this._buf.delete(this._start, this._length, 0L, false);
            }
        }

        @Override // textwarrior.common.UndoStack.Command
        public void redo() {
            UndoStack.this._buf.insert(this._data.toCharArray(), this._start, 0L, false);
        }

        @Override // textwarrior.common.UndoStack.Command
        public int findRedoPosition() {
            return this._start + this._length;
        }

        @Override // textwarrior.common.UndoStack.Command
        public int findUndoPosition() {
            return this._start;
        }
    }

    private class DeleteCommand extends Command {
        public DeleteCommand(int i, int i2, int i3) {
            super();
            this._start = i;
            this._length = i2;
            this._group = i3;
        }

        @Override // textwarrior.common.UndoStack.Command
        public boolean merge(int i, int i2, long j) {
            if (UndoStack.this._lastEditTime < 0 || j - UndoStack.this._lastEditTime >= Command.MERGE_TIME || i != ((this._start - this._length) - i2) + 1) {
                return false;
            }
            this._start = i;
            this._length += i2;
            UndoStack.this.trimStack();
            return true;
        }

        @Override // textwarrior.common.UndoStack.Command
        public void recordData() {
            this._data = new String(UndoStack.this._buf.gapSubSequence(this._length));
        }

        @Override // textwarrior.common.UndoStack.Command
        public void undo() {
            if (this._data == null) {
                recordData();
                UndoStack.this._buf.shiftGapStart(this._length);
            } else {
                UndoStack.this._buf.insert(this._data.toCharArray(), this._start, 0L, false);
            }
        }

        @Override // textwarrior.common.UndoStack.Command
        public void redo() {
            UndoStack.this._buf.delete(this._start, this._length, 0L, false);
        }

        @Override // textwarrior.common.UndoStack.Command
        public int findRedoPosition() {
            return this._start;
        }

        @Override // textwarrior.common.UndoStack.Command
        public int findUndoPosition() {
            return this._start + this._length;
        }
    }
}
