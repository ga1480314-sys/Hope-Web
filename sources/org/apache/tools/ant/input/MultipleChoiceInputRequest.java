package org.apache.tools.ant.input;

import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.Vector;

/* JADX INFO: loaded from: classes2.dex */
public class MultipleChoiceInputRequest extends InputRequest {
    private final LinkedHashSet<String> choices;

    @Deprecated
    public MultipleChoiceInputRequest(String str, Vector<String> vector) {
        this(str, (Collection<String>) vector);
    }

    public MultipleChoiceInputRequest(String str, Collection<String> collection) {
        super(str);
        if (collection == null) {
            throw new IllegalArgumentException("choices must not be null");
        }
        this.choices = new LinkedHashSet<>(collection);
    }

    public Vector<String> getChoices() {
        return new Vector<>(this.choices);
    }

    @Override // org.apache.tools.ant.input.InputRequest
    public boolean isInputValid() {
        return this.choices.contains(getInput()) || (getInput().isEmpty() && getDefaultValue() != null);
    }
}
