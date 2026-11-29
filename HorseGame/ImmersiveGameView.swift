import SceneKit
import SwiftUI

/// SwiftUI host for the immersive SceneKit ranch (full game, not a demo).
struct ImmersiveGameView: View {
    @ObservedObject var session: GameSession
    @StateObject private var holder = ImmersiveHolder()
    @ObservedObject private var densifyLoad = DensifyLoadingState.shared
    @State private var showWorldMap = false

    var body: some View {
        let controller = holder.ensure(session: session)
        ZStack {
            ImmersiveSCNRepresentable(controller: controller)
                .ignoresSafeArea()
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            if value.startLocation.x > UIScreen.main.bounds.width * 0.45 {
                                controller.lookFromDrag(translation: value.translation)
                            } else {
                                let dx = Float(value.translation.width / 70)
                                let dy = Float(-value.translation.height / 70)
                                controller.steer = max(-1, min(1, dx))
                                controller.depth = max(-1, min(1, dy))
                            }
                        }
                        .onEnded { _ in
                            controller.steer = 0
                            controller.depth = 0
                            controller.endLookDrag()
                        }
                )

            if densifyLoad.isActive {
                VStack(spacing: 10) {
                    ProgressView(value: densifyLoad.progress)
                        .progressViewStyle(.linear)
                        .frame(maxWidth: 220)
                    Text(densifyLoad.label)
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundStyle(Color(RanchPalette.hudInk))
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 14)
                .background(
                    Color(RanchPalette.cream).opacity(0.94),
                    in: RoundedRectangle(cornerRadius: 14)
                )
                .padding(.top, 56)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .allowsHitTesting(false)
            }

            VStack(spacing: 0) {
                HStack {
                    Text(controller.hudLine)
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(Color(RanchPalette.hudInk))
                        .padding(10)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(RanchPalette.cream).opacity(0.94),
                                    Color(red: 0.88, green: 0.94, blue: 0.86).opacity(0.88)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            in: RoundedRectangle(cornerRadius: 12)
                        )
                    Spacer()
                }
                .padding(.horizontal, 12)
                .padding(.top, 8)

                Spacer()

                Text(controller.promptText)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color(RanchPalette.hudInk))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(
                        Color(RanchPalette.cream).opacity(0.92),
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                    .padding(.bottom, 8)

                HStack(spacing: 10) {
                    Button("Gait−") { controller.bumpGait(-1) }
                    Button("Gait+") { controller.bumpGait(1) }
                    Button("Dressage") { controller.requestDressage() }
                    Button("Jump") { controller.requestJump() }
                    Button("Map") { showWorldMap = true }
                }
                .buttonStyle(.bordered)
                .tint(Color(RanchPalette.accent))
                .padding(.bottom, 4)

                HStack(spacing: 8) {
                    Button("Interact") { controller.interact() }
                    Button("Brush") { controller.careBrush() }
                    Button("Water") { controller.careWater() }
                    Button("Pack") { session.panel = .pack }
                    Button("Quests") { session.panel = .quests }
                    Button("Travel") { session.panel = .travel }
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.18, green: 0.48, blue: 0.38))
                .padding(.bottom, 12)
            }
        }
        .onAppear {
            if let place = session.pendingTravel {
                session.pendingTravel = nil
                controller.teleport(to: place)
            }
        }
        .fullScreenCover(isPresented: $showWorldMap) {
            WorldMap3DView(
                session: session,
                playerAt: controller.closestHub(),
                onTravel: { place in
                    controller.teleport(to: place)
                    showWorldMap = false
                },
                onClose: { showWorldMap = false }
            )
        }
        .sheet(isPresented: Binding(
            get: { if case .travel = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            TravelSheet(session: session, onTravel: { place in
                controller.teleport(to: place)
                session.panel = .none
            })
        }
        .sheet(isPresented: Binding(
            get: { if case .shop = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            if case .shop(let shop) = session.panel {
                ShopSheet(session: session, shop: shop)
            }
        }
        .sheet(isPresented: Binding(
            get: { if case .show = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            if case .show(let kind) = session.panel {
                ShowSheet(session: session, kind: kind) { k in
                    controller.beginShow(k)
                }
            }
        }
        .sheet(isPresented: Binding(
            get: { if case .quests = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            QuestSheet(session: session)
        }
        .sheet(isPresented: Binding(
            get: { if case .farm = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            FarmSheet(session: session)
        }
        .sheet(isPresented: Binding(
            get: { if case .rosa = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            RosaSheet(session: session)
        }
        .sheet(isPresented: Binding(
            get: { if case .juan = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            JuanSheet(session: session)
        }
        .sheet(isPresented: Binding(
            get: { if case .stalls = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            StallSheet(session: session) {
                controller.refreshActiveHorse()
            }
        }
        .sheet(isPresented: Binding(
            get: { if case .wardrobe = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            WardrobeSheet(session: session) {
                controller.refreshRiderLook()
            }
        }
        .sheet(isPresented: Binding(
            get: { if case .pack = session.panel { return true }; return false },
            set: { if !$0 { session.panel = .none } }
        )) {
            PackSheet(session: session)
        }
    }
}

final class ImmersiveHolder: ObservableObject {
    @Published private(set) var controller: ImmersiveGameController?
    func ensure(session: GameSession) -> ImmersiveGameController {
        if let controller { return controller }
        let created = ImmersiveGameController(session: session)
        self.controller = created
        return created
    }
}

private struct ImmersiveSCNRepresentable: UIViewRepresentable {
    let controller: ImmersiveGameController

    func makeUIView(context: Context) -> SCNView {
        let view = SCNView(frame: .zero)
        controller.attach(to: view)
        view.pointOfView = controller.cameraNode
        return view
    }

    func updateUIView(_ uiView: SCNView, context: Context) {
        uiView.pointOfView = controller.cameraNode
    }
}
