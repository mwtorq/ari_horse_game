// Sound on iPhone and iPad (B1141). Unity's default sound session ("ambient") goes quiet whenever the device is set
// to silent, which on an iPad is a Control Center switch that is easy to miss. The game asks for "playback" instead,
// mixed with any music already playing, so its sound plays whenever the volume is up.
#import <AVFoundation/AVFoundation.h>
#include <string.h>

extern "C" int AHC_AudioPlayback()
{
    AVAudioSession* s = [AVAudioSession sharedInstance];
    NSError* e = nil;
    BOOL ok = [s setCategory:AVAudioSessionCategoryPlayback withOptions:AVAudioSessionCategoryOptionMixWithOthers error:&e];
    if (ok) ok = [s setActive:YES error:&e];
    if (!ok && e != nil) NSLog(@"[Sound] audio session: %@", e.localizedDescription);
    return ok ? 1 : 0;
}

// One line for the Memory page: the session's category, where sound goes and the device volume (0 to 100).
extern "C" char* AHC_AudioRoute()
{
    AVAudioSession* s = [AVAudioSession sharedInstance];
    NSMutableString* out = [NSMutableString stringWithString:(s.category ?: @"?")];
    [out replaceOccurrencesOfString:@"AVAudioSessionCategory" withString:@"" options:0 range:NSMakeRange(0, out.length)];
    for (AVAudioSessionPortDescription* p in s.currentRoute.outputs) [out appendFormat:@", %@", p.portName];
    [out appendFormat:@", volume %d%%", (int)lroundf(s.outputVolume * 100.f)];
    if (s.secondaryAudioShouldBeSilencedHint) [out appendString:@", other app's audio playing"];
    return strdup(out.UTF8String);   // freed by the caller's marshaling
}
