package org.apache.tools.ant.input;

import java.util.Arrays;
import org.apache.tools.ant.BuildException;

/* JADX INFO: loaded from: classes2.dex */
public class SecureInputHandler extends DefaultInputHandler {
    @Override // org.apache.tools.ant.input.DefaultInputHandler, org.apache.tools.ant.input.InputHandler
    public void handleInput(InputRequest inputRequest) throws BuildException {
        String prompt = getPrompt(inputRequest);
        do {
            char[] password = System.console().readPassword(prompt, new Object[0]);
            if (password == null) {
                throw new BuildException("unexpected end of stream while reading input");
            }
            inputRequest.setInput(new String(password));
            Arrays.fill(password, ' ');
        } while (!inputRequest.isInputValid());
    }
}
