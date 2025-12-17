package cn.bizzan.ui.seller;

import cn.bizzan.base.Contract;



public class SellerApplyContract {

    interface View extends Contract.BaseView<SellerApplyContract.Presenter> {

        void getCancelSuccess(String message);

        void getCancelFail(int e, String meg);

    }

    interface Presenter extends Contract.BasePresenter {
        void MerchantCancel(String detail);

    }
}