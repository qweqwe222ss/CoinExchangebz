package cn.bizzan.entity;

import java.io.Serializable;

public class SearchBean implements Serializable {

    @Override
    public String toString() {
        return "SearchBean{" +
                "isCollect=" + isCollect +
                ", symbol='" + symbol + '\'' +
                ", type='" + type + '\'' +
                '}';
    }

    public SearchBean(boolean isCollect, String symbol, String type) {
        this.isCollect = isCollect;
        this.symbol = symbol;
        this.type = type;
    }

    public boolean isCollect() {
        return isCollect;
    }

    public void setCollect(boolean collect) {
        isCollect = collect;
    }

    private boolean isCollect; // 是否收藏
    private String symbol;
    private String type;

    public String getSymbol() {
        return symbol;
    }

    public void setSymbol(String symbol) {
        this.symbol = symbol;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }


}
