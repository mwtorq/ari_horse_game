import SceneKit
import UIKit

/// Soft HT mill accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMillLook3D {

    static func applyAll(on root: SCNNode) {
        addWaterWheel(on: root)
        addMillRace(on: root)
        addGrainHopper(on: root)
        addMillstones(on: root)
        addFlourSacks(on: root)
        addMillShaft(on: root)
        addChute(on: root)
        addLever(on: root)
        addSpillBoards(on: root)
        addMealBin(on: root)
        addTailRace(on: root)
        addMillerStool(on: root)
        polishMillMaterials(on: root)
    }

    // MARK: - WaterWheel

    /// Soft waterwheel accent.
    private static func addWaterWheel(on root: SCNNode) {
        if root.childNode(withName: "htMillWheel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillWheel"
        let p = WorldCoords3D.place(.barn)
        let wheel = GeometryKit3D.millWaterWheel()
        wheel.position = SCNVector3(p.x + 10.0, 0, p.z - 4.0)
        group.addChildNode(wheel)
        root.addChildNode(group)
    }

    // MARK: - MillRace

    /// Soft millrace accent.
    private static func addMillRace(on root: SCNNode) {
        if root.childNode(withName: "htMillRace", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillRace"
        let p = WorldCoords3D.place(.barn)
        let race = GeometryKit3D.millRaceChannel()
        race.position = SCNVector3(p.x + 10.0, 0, p.z - 5.5)
        group.addChildNode(race)
        root.addChildNode(group)
    }

    // MARK: - GrainHopper

    /// Soft grainhopper accent.
    private static func addGrainHopper(on root: SCNNode) {
        if root.childNode(withName: "htGrainHopper", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainHopper"
        let p = WorldCoords3D.place(.barn)
        let hopper = GeometryKit3D.millGrainHopper()
        hopper.position = SCNVector3(p.x + 8.5, 0, p.z - 3.5)
        group.addChildNode(hopper)
        root.addChildNode(group)
    }

    // MARK: - Millstones

    /// Soft millstones accent.
    private static func addMillstones(on root: SCNNode) {
        if root.childNode(withName: "htMillstones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillstones"
        let p = WorldCoords3D.place(.barn)
        let stones = GeometryKit3D.millStonePair()
        stones.position = SCNVector3(p.x + 8.0, 0, p.z - 4.5)
        group.addChildNode(stones)
        root.addChildNode(group)
    }

    // MARK: - FlourSacks

    /// Soft floursacks accent.
    private static func addFlourSacks(on root: SCNNode) {
        if root.childNode(withName: "htFlourSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlourSacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let sack = GeometryKit3D.flourSack(index: i)
            sack.position = SCNVector3(p.x + 7.0 + Float(i) * 0.45, 0, p.z - 3.0)
            group.addChildNode(sack)
        }
        root.addChildNode(group)
    }

    // MARK: - MillShaft

    /// Soft millshaft accent.
    private static func addMillShaft(on root: SCNNode) {
        if root.childNode(withName: "htMillShaft", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillShaft"
        let p = WorldCoords3D.place(.barn)
        let shaft = GeometryKit3D.millDriveShaft()
        shaft.position = SCNVector3(p.x + 9.2, 1.2, p.z - 4.0)
        group.addChildNode(shaft)
        root.addChildNode(group)
    }

    // MARK: - Chute

    /// Soft chute accent.
    private static func addChute(on root: SCNNode) {
        if root.childNode(withName: "htMillChute", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillChute"
        let p = WorldCoords3D.place(.barn)
        let chute = GeometryKit3D.millFlourChute()
        chute.position = SCNVector3(p.x + 7.5, 0.8, p.z - 4.8)
        group.addChildNode(chute)
        root.addChildNode(group)
    }

    // MARK: - Lever

    /// Soft lever accent.
    private static func addLever(on root: SCNNode) {
        if root.childNode(withName: "htMillLever", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillLever"
        let p = WorldCoords3D.place(.barn)
        let lever = GeometryKit3D.millGateLever()
        lever.position = SCNVector3(p.x + 9.5, 0, p.z - 3.2)
        group.addChildNode(lever)
        root.addChildNode(group)
    }

    // MARK: - SpillBoards

    /// Soft spillboards accent.
    private static func addSpillBoards(on root: SCNNode) {
        if root.childNode(withName: "htSpillBoards", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSpillBoards"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let board = GeometryKit3D.millSpillBoard(index: i)
            board.position = SCNVector3(p.x + 10.5 + Float(i) * 0.6, 0, p.z - 6.2)
            group.addChildNode(board)
        }
        root.addChildNode(group)
    }

    // MARK: - MealBin

    /// Soft mealbin accent.
    private static func addMealBin(on root: SCNNode) {
        if root.childNode(withName: "htMealBin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMealBin"
        let p = WorldCoords3D.place(.barn)
        let bin = GeometryKit3D.millMealBin()
        bin.position = SCNVector3(p.x + 6.5, 0, p.z - 4.2)
        group.addChildNode(bin)
        root.addChildNode(group)
    }

    // MARK: - TailRace

    /// Soft tailrace accent.
    private static func addTailRace(on root: SCNNode) {
        if root.childNode(withName: "htTailRace", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTailRace"
        let p = WorldCoords3D.place(.barn)
        let tail = GeometryKit3D.millTailRace()
        tail.position = SCNVector3(p.x + 11.5, 0, p.z - 4.0)
        group.addChildNode(tail)
        root.addChildNode(group)
    }

    // MARK: - MillerStool

    /// Soft millerstool accent.
    private static func addMillerStool(on root: SCNNode) {
        if root.childNode(withName: "htMillerStool", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMillerStool"
        let p = WorldCoords3D.place(.barn)
        let stool = GeometryKit3D.millerStool()
        stool.position = SCNVector3(p.x + 7.2, 0, p.z - 3.6)
        group.addChildNode(stool)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft ranch neutrals — no chrome.
    private static func polishMillMaterials(on root: SCNNode) {
        let names = [
            "htMillWheel", "htMillRace", "htGrainHopper", "htMillstones",
            "htFlourSacks", "htMillShaft", "htMillChute", "htMillLever",
            "htSpillBoards", "htMealBin", "htTailRace", "htMillerStool",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("grain") || n.contains("flour") || n.contains("wood") {
                        mat.roughness.contents = NSNumber(value: 0.92)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    } else if n.contains("metal") || n.contains("iron") || n.contains("blade") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.3)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.04)
                    }
                }
            }
        }
    }
}
