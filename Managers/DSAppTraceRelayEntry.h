#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class NSString;

@interface DSAppTraceRelayEntry : NSObject
{
  BOOL _primed;
  BOOL _reportedMissing;
  BOOL _reportedFound;
  BOOL _reportedPath;
  BOOL _reportedUnreadable;
  BOOL _reportedNoMarker;
  NSString * _bundle;
  NSString * _path;
  NSUInteger _offset;
  double _lastResolve;
  NSInteger _linesRelayed;
  NSString * _container;
  NSString * _markerSeen;
}
- (id)bundle;
- (void)setBundle:(id)arg1;
- (id)path;
- (void)setPath:(id)arg1;
- (id)offset;
- (void)setOffset:(id)arg1;
- (BOOL)primed;
- (void)setPrimed:(id)arg1;
- (id)lastResolve;
- (void)setLastResolve:(id)arg1;
- (BOOL)reportedMissing;
- (void)setReportedMissing:(id)arg1;
- (BOOL)reportedFound;
- (void)setReportedFound:(id)arg1;
- (id)linesRelayed;
- (void)setLinesRelayed:(id)arg1;
- (BOOL)reportedPath;
- (void)setReportedPath:(id)arg1;
- (BOOL)reportedUnreadable;
- (void)setReportedUnreadable:(id)arg1;
- (id)container;
- (void)setContainer:(id)arg1;
- (id)markerSeen;
- (void)setMarkerSeen:(id)arg1;
- (BOOL)reportedNoMarker;
- (void)setReportedNoMarker:(id)arg1;
@end
