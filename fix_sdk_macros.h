/* Fix macros for clang-10 compatibility with iOS 16.5 SDK */
#ifndef NS_FORMAT_ARGUMENT
#define NS_FORMAT_ARGUMENT(x)
#endif

#ifndef NS_SWIFT_SENDABLE
#define NS_SWIFT_SENDABLE
#endif

#ifndef __SWIFT_ATTR_SUPPORTS_SENDABLE_DECLS
#define __SWIFT_ATTR_SUPPORTS_SENDABLE_DECLS 0
#endif

/* _Nullable_result is clang 11+ only */
#ifndef _Nullable_result
#define _Nullable_result
#endif

/* swift_attr is clang 11+ only */
#ifndef swift_attr
#define swift_attr(x)
#endif

/* __BEGIN_DECLS / __END_DECLS for C compatibility with newer SDKs */
#ifndef __BEGIN_DECLS
#define __BEGIN_DECLS
#endif
#ifndef __END_DECLS
#define __END_DECLS
#endif