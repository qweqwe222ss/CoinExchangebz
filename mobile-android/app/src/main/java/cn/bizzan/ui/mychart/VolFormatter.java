package cn.bizzan.ui.mychart;


import com.github.mikephil.charting.components.YAxis;
import com.github.mikephil.charting.formatter.YAxisValueFormatter;

import java.text.DecimalFormat;

import cn.bizzan.utils.DecimalFormatUtils;

public class VolFormatter implements YAxisValueFormatter {

    private final int unit;
    private DecimalFormat mFormat;
    private String u;

    public VolFormatter(int unit) {
        if (unit == 1) {
            mFormat = DecimalFormatUtils.getDecimalFormat("#0");
        } else {
            mFormat = DecimalFormatUtils.getDecimalFormat("#0.00");
        }
        this.unit = unit;
        this.u = MyUtils.getVolUnit(unit);
    }


    @Override
    public String getFormattedValue(float value, YAxis yAxis) {
        value = value / unit;
        if (value == 0) {
            return u;
        }
        return mFormat.format(value);
    }
}
