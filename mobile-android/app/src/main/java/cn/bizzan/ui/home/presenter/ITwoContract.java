package cn.bizzan.ui.home.presenter;

import cn.bizzan.base.Contract;

public interface ITwoContract {

    interface TwoPresenter extends Contract.BasePresenter {
    }

    interface TwoView extends Contract.BaseView<TwoPresenter> {
    }

    interface TwoExchangePresenter extends Contract.BasePresenter {
    }

    interface TwoExchangeView extends Contract.BaseView<ITwoContract.TwoExchangePresenter> {
    }

    interface TwoFuturesPresenter extends Contract.BasePresenter {
    }

    interface TwoFuturesView extends Contract.BaseView<ITwoContract.TwoFuturesPresenter> {
    }

    interface SearchPresenter extends Contract.BasePresenter {
        void delete(String token, String symbol, final int position);

        void add(String token, String symbol, final int position);
    }

    interface SearchView extends Contract.BaseView<ITwoContract.SearchPresenter> {

        void deleteSuccess(String obj, String symbol, int position);

        void deleteFail(Integer code, String toastMessage);

        void addSuccess(String obj, String symbol, int position);

        void addFail(Integer code, String toastMessage);
    }
}
