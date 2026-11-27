import SwiftUI

/// Legacy entry — prefer CreatorFlowView. Kept compiling for project membership.
struct OnboardingView: View {
    var onDone: (PlayerProfile) -> Void
    var body: some View {
        CreatorFlowView { save in
            onDone(save.lookProfile)
        }
    }
}
