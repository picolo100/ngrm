#import <objc/runtime.h>
#import <Foundation/Foundation.h>
#import <dlfcn.h>

__attribute__((constructor)) static void bypassSiri(void) {
    dlopen("/System/Library/Frameworks/Intents.framework/Intents", RTLD_NOW);
    Class cls = objc_getClass("INPreferences");
    if (!cls) return;

    Method mStatus = class_getClassMethod(cls, NSSelectorFromString(@"siriAuthorizationStatus"));
    if (mStatus) {
        method_setImplementation(mStatus, imp_implementationWithBlock(^NSInteger(id self) {
            return 0; // INSiriAuthorizationStatusNotDetermined
        }));
    }

    Method mReq = class_getClassMethod(cls, NSSelectorFromString(@"requestSiriAuthorization:"));
    if (mReq) {
        method_setImplementation(mReq, imp_implementationWithBlock(^void(id self, void (^handler)(NSInteger)) {
            if (handler) handler(1); // INSiriAuthorizationStatusRestricted
        }));
    }

    Method mLang = class_getClassMethod(cls, NSSelectorFromString(@"siriLanguageCode"));
    if (mLang) {
        method_setImplementation(mLang, imp_implementationWithBlock(^NSString *(id self) {
            return nil;
        }));
    }
}
