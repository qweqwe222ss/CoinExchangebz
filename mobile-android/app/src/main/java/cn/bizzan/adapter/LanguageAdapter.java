package cn.bizzan.adapter;

import android.support.annotation.Nullable;

import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import cn.bizzan.R;

import java.util.List;

public class LanguageAdapter extends BaseQuickAdapter<String, BaseViewHolder> {
    String language;
    public LanguageAdapter(int layoutResId, @Nullable List<String> data, String language) {
        super(layoutResId, data);
        this.language = language;
    }


    @Override
    protected void convert(BaseViewHolder helper, String item) {
        helper.setText(R.id.tv_item_language, item);

        if (language.equals(item)) {
            helper.setVisible(R.id.iv_item_language,true);
        }

    }
}
