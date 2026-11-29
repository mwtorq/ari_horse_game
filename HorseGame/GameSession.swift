import Combine
import Foundation

final class GameSession: ObservableObject {
    @Published var save: GameSave {
        didSet { save.save() }
    }
    @Published var toast: String = ""
    @Published var mounted: Bool = true
    @Published var leading: Bool = false
    @Published var panel: Panel = .none
    @Published var showRun: ShowRuntime?
    /// Hub chosen on the world map before the ranch scene exists; consumed when play starts.
    @Published var pendingTravel: WorldPlace?

    enum Panel: Equatable {
        case none
        case travel
        case shop(String)
        case show(ShowKind)
        case quests
        case farm
        case rosa
        case juan
        case stalls
        case wardrobe
        case pack
    }

    init(save: GameSave) {
        self.save = save
    }

    func persist() { save.save() }

    func flash(_ msg: String) {
        toast = msg
    }

    func mutate(_ body: (inout GameSave) -> Void) {
        var copy = save
        body(&copy)
        save = copy
    }
}
