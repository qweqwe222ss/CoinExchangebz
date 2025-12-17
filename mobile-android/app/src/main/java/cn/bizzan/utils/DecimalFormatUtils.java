package cn.bizzan.utils;

import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

public class DecimalFormatUtils {

    //因多语言DecimalFormat格式化后的小数点变为逗号，手动去声明小数点为‘.’
    public static DecimalFormat getDecimalFormat(String pattern){

        DecimalFormat df = new DecimalFormat(pattern);
        DecimalFormatSymbols dfs = new DecimalFormatSymbols();
        dfs.setDecimalSeparator('.');
        df.setDecimalFormatSymbols(dfs);
        return df;
    }

}
