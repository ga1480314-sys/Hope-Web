package com.venter.hopweb.u.add;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.widget.EditText;
import com.flask.colorpicker.ColorPickerView;
import com.flask.colorpicker.OnColorSelectedListener;
import com.flask.colorpicker.builder.ColorPickerClickListener;
import com.flask.colorpicker.builder.ColorPickerDialogBuilder;
import com.venter.hopweb.R;
import org.eclipse.jgit.transport.WalkEncryption;

/* JADX INFO: loaded from: classes2.dex */
public class ChooseColor {
    String HEXText;
    private String colorString;
    private String ToColor = "";
    boolean IsWell = true;

    public ChooseColor noWell() {
        this.IsWell = false;
        return this;
    }

    public void choose(Context context, String str, final EditText editText) {
        this.colorString = str;
        this.HEXText = str;
        try {
            Color.parseColor(str);
            this.ToColor = str;
        } catch (Exception unused) {
            this.ToColor = "#FFFFFF";
        }
        ColorPickerDialogBuilder.with(context).setTitle(R.string.choose_color).initialColor(Color.parseColor(this.ToColor)).wheelType(ColorPickerView.WHEEL_TYPE.CIRCLE).density(12).lightnessSliderOnly().setOnColorSelectedListener(new OnColorSelectedListener() { // from class: com.venter.hopweb.u.add.ChooseColor.2
            @Override // com.flask.colorpicker.OnColorSelectedListener
            public void onColorSelected(int i) {
                ChooseColor chooseColor = ChooseColor.this;
                chooseColor.HEXText = ChooseColor.convertToRGB(i, chooseColor.IsWell);
            }
        }).setPositiveButton(android.R.string.ok, new ColorPickerClickListener() { // from class: com.venter.hopweb.u.add.ChooseColor.1
            @Override // com.flask.colorpicker.builder.ColorPickerClickListener
            public void onClick(DialogInterface dialogInterface, int i, Integer[] numArr) {
                ChooseColor chooseColor = ChooseColor.this;
                chooseColor.HEXText = ChooseColor.convertToRGB(i, chooseColor.IsWell);
                ChooseColor chooseColor2 = ChooseColor.this;
                chooseColor2.colorString = chooseColor2.HEXText;
                editText.setText(ChooseColor.this.colorString);
            }
        }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).build().show();
    }

    public static String convertToRGB(int i, boolean z) {
        String hexString = Integer.toHexString(Color.red(i));
        String hexString2 = Integer.toHexString(Color.green(i));
        String hexString3 = Integer.toHexString(Color.blue(i));
        if (hexString.length() == 1) {
            hexString = WalkEncryption.Vals.DEFAULT_VERS + hexString;
        }
        if (hexString2.length() == 1) {
            hexString2 = WalkEncryption.Vals.DEFAULT_VERS + hexString2;
        }
        if (hexString3.length() == 1) {
            hexString3 = WalkEncryption.Vals.DEFAULT_VERS + hexString3;
        }
        if (z) {
            return "#" + hexString.toUpperCase() + hexString2.toUpperCase() + hexString3.toUpperCase();
        }
        return hexString.toUpperCase() + hexString2.toUpperCase() + hexString3.toUpperCase();
    }
}
