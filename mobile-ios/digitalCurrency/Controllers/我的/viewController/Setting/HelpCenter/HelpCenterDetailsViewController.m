//
//  HelpCenterDetailsViewController.m
//  digitalCurrency
//
//  Created by chu on 2019/8/10.
//  Copyright © 2019年 BIZZAN. All rights reserved.
//

#import "HelpCenterDetailsViewController.h"
#import <WebKit/WebKit.h>

@interface HelpCenterDetailsViewController ()<WKNavigationDelegate,WKUIDelegate>

{

    NSString *_title;
    NSString *_source;
    NSString *_content;
}

@property (nonatomic, strong) UIScrollView *scrollView;
@property(nonatomic,strong)WKWebView *webView;

@end

@implementation HelpCenterDetailsViewController

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    NSString *js=[NSString stringWithFormat:@"var script = document.createElement('script');"
    "script.type = 'text/javascript';"
    "script.text = \"function ResizeImages() { "
    "var myimg,oldwidth,oldheight;"
    "var maxwidth=%f;"// 图片宽度
    "for(i=0;i <document.images.length;i++){"
    "myimg = document.images[i];"
    "if(myimg.width > maxwidth){"
    "myimg.width = maxwidth;"
    "}"
    "}"
    "}\";"
    "document.getElementsByTagName('head')[0].appendChild(script);"
    "var meta = document.createElement('meta'); meta.setAttribute('name', 'viewport'); meta.setAttribute('content', 'width=device-width');" "document.getElementsByTagName('head')[0].appendChild(meta);"
                  "document.getElementsByTagName('body')[0].style.webkitTextFillColor= '#E6E6E6'"
                  ,(kWindowW - 40)];

    WKUserScript *wkUScript = [[WKUserScript alloc] initWithSource:js injectionTime:WKUserScriptInjectionTimeAtDocumentEnd forMainFrameOnly:YES];

    WKUserContentController *wkUController = [[WKUserContentController alloc] init];

    [wkUController addUserScript:wkUScript];

    WKWebViewConfiguration *wkWebConfig = [[WKWebViewConfiguration alloc] init];

    wkWebConfig.userContentController = wkUController;

    
    self.webView = [[WKWebView alloc] initWithFrame:CGRectMake(0, 0, kWindowW, kWindowH-NEW_NavHeight) configuration:wkWebConfig];
    self.webView.navigationDelegate = self;
    self.webView.UIDelegate = self;
    self.webView.backgroundColor = [UIColor clearColor];
    self.webView.opaque = NO;
    self.webView.scrollView.scrollEnabled = NO;
    [self loadScrollView];
    [self initData];
    [self loadSubViews];
}



- (void)loadScrollView{
    self.scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0, kWindowW, kWindowH - NEW_NavHeight)];
    self.scrollView.contentSize = CGSizeMake(kWindowW, kWindowH - NEW_NavHeight);
    [self.view addSubview:self.scrollView];
}

- (void)loadSubViews{
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(15, 15, kWindowW - 30, 0)];
    label.numberOfLines = 0;
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont systemFontOfSize:23];
    label.text = _title;
    CGSize maxSize = CGSizeMake(kWindowW - 30, MAXFLOAT);
    CGSize a = [label sizeThatFits:maxSize];
    label.frame = CGRectMake(15, 15, kWindowW - 30, a.height);
    label.textColor = RGBOF(0xe6e6e6);
    [self.scrollView addSubview:label];

    UILabel *source = [[UILabel alloc] initWithFrame:CGRectMake(15, CGRectGetMaxY(label.frame) + 10, kWindowW - 30, 15)];
    source.text = _source;
    source.textAlignment = NSTextAlignmentCenter;
    source.font = [UIFont systemFontOfSize:13];
    source.textColor = RGBOF(0x999999);
    [self.scrollView addSubview:source];

    UIView *lineView = [[UIView alloc] initWithFrame:CGRectMake(15, CGRectGetMaxY(source.frame) + 8, kWindowW - 30, 1)];
    lineView.backgroundColor = RGBOF(0x333333);
    [self.scrollView addSubview:lineView];

    _webView.frame = CGRectMake(0, CGRectGetMaxY(lineView.frame), kWindowW, kWindowH - NEW_NavHeight - CGRectGetMaxY(lineView.frame));

    [self.scrollView addSubview:_webView];
}

- (void)initData{
    _title = self.contentModel.title;
    NSString *time = self.contentModel.createTime;
    _source = [NSString stringWithFormat:@"%@  BIZZAN交易所",time];
    _content = self.contentModel.content;
    [self getData];
}


//加载完成之后调用
//-(void)webView:(WKWebView *)webView didFinishNavigation:(null_unspecified WKNavigation *)navigation{
//
//    self.webView.scrollView.scrollEnabled = NO;
////    [webView evaluateJavaScript:@"document.getElementsByTagName('body')[0].style.webkitTextSizeAdjust= '200%'" completionHandler:nil];
//    [webView evaluateJavaScript:@"document.documentElement.scrollHeight"completionHandler:^(id _Nullable result,NSError * _Nullable error){
//        CGRect frame = _webView.frame;
//        _webView.frame = CGRectMake(frame.origin.x, frame.origin.y, frame.size.width, [result floatValue] + 10);
//        self.scrollView.contentSize = CGSizeMake(kWindowW, CGRectGetMaxY(_webView.frame));
//    }];
//}

#pragma mark - WKNavigationDelegate
// 页面加载完成之后调用
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation{
    NSLog(@"加载完成");
    
    [webView evaluateJavaScript:@"document.body.scrollHeight"completionHandler:^(id _Nullable result,NSError * _Nullable error){
        
        CGRect frame = _webView.frame;
        _webView.frame = CGRectMake(frame.origin.x, frame.origin.y, frame.size.width, [result floatValue] + 10);
        self.scrollView.contentSize = CGSizeMake(kWindowW, CGRectGetMaxY(_webView.frame));
    }];
 
}


- (void)getData{
    [EasyShowLodingView showLodingText:[[ChangeLanguage bundle] localizedStringForKey:@"loading" value:nil table:@"English"]];
    NSString *url = [NSString stringWithFormat:@"%@%@",HOST, @"uc/ancillary/more/help/detail"];
    NSDictionary *param = @{@"id":self.contentModel.ID};
    [[XBRequest sharedInstance] postDataWithUrl:url Parameter:param ResponseObject:^(NSDictionary *responseResult) {
        [EasyShowLodingView hidenLoding];
        NSLog(@"responseResult --- %@",responseResult);
        if (![responseResult objectForKey:@"resError"]) {
            NSDictionary *data = responseResult[@"data"];
            _title = data[@"title"];
            _content = data[@"content"];
            _source = [NSString stringWithFormat:@"%@  BIZZAN交易所",data[@"createTime"]];
            NSString *htmlStr = [NSString stringWithFormat:@"<head><style>img{max-width:%dpx !important;}</style></head>%@",(int)(kWindowW - 50), _content];
            [_webView loadHTMLString:htmlStr baseURL:[NSURL URLWithString:HOST]];
        }
    }];
}


@end
