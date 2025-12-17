//
//  SecondHeader.h
//  digitalCurrency
//
//  Created by sunliang on 2019/4/14.
//  Copyright © 2019年 BIZZAN. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface SecondHeader : UIView
+(SecondHeader *)instancesectionHeaderViewWithFrame:(CGRect)Rect;

@property (weak, nonatomic) IBOutlet UIButton *upbutton;
@property (weak, nonatomic) IBOutlet UIButton *downbutton;
@property (weak, nonatomic) IBOutlet UIView *leftline;
@property (weak, nonatomic) IBOutlet UIView *rightline;
@property (nonatomic,copy)void (^upBlock)(void);
@property (nonatomic,copy)void (^downBlock)(void);
@end
