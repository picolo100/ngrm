#import <objc/runtime.h>
#import <Foundation/Foundation.h>

__attribute__((constructor)) static void bypassSiri(void) {
    Class cls = objc_getClass("INPreferences");
    if (cls) {
        Method m = class_getClassMethod(cls, NSSelectorFromString(@"siriAuthorizationStatus"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^NSInteger(id self) { return 0; }));
    }
}
