#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

static NSString *const CORRECT_CODE = @"han123456";
static BOOL g_unlock = NO;

%hook FlutterSharedPreferencesPlugin

- (void)getBool:(NSString *)key result:(id)result {
    if ([key isEqualToString:@"isSponsor"]) {
        if(g_unlock){
            %orig(key, @(YES));
            return;
        }
    }
    %orig;
}

- (void)getInt:(NSString *)key result:(id)result {
    if ([key isEqualToString:@"sponsor_time"]) {
        if(g_unlock){
            %orig(key, @([[NSDate date] timeIntervalSince1970]*1000));
            return;
        }
    }
    %orig;
}

%end

%ctor {
    %init();
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"验证解锁" message:@"请输入本地验证码" preferredStyle:UIAlertControllerStyleAlert];
        [alert addTextFieldWithConfigurationHandler:^(UITextField *tf) {
            tf.placeholder = @"输入验证码";
        }];

        UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确认" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            NSString *input = alert.textFields.firstObject.text;
            if([input isEqualToString:CORRECT_CODE]){
                g_unlock = YES;
                NSLog(@"✅ HvfUnlock:验证码正确，解锁成功");
            }else{
                NSLog(@"❌ HvfUnlock:验证码错误");
            }
        }];
        UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil];
        [alert addAction:okAction];
        [alert addAction:cancelAction];

        UIViewController *rootVC = [UIApplication sharedApplication].keyWindow.rootViewController;
        [rootVC presentViewController:alert animated:YES completion:nil];
    });
}