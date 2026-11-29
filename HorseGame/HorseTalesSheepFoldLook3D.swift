import SceneKit
import UIKit

/// Soft HT sheep fold accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSheepFoldLook3D {

    static func applyAll(on root: SCNNode) {
        addFoldPen(on: root)
        addWoolBales(on: root)
        addShearingBench(on: root)
        addLambCreep(on: root)
        addMineralBlock(on: root)
        addWaterTrough(on: root)
        addHayRack(on: root)
        addShears(on: root)
        addFoldGate(on: root)
        addShadeShelter(on: root)
        addSortingRace(on: root)
        addDippingTub(on: root)
        polishSheepFoldMaterials(on: root)
    }

    // MARK: - FoldPen

    /// Soft foldpen accent.
    private static func addFoldPen(on root: SCNNode) {
        if root.childNode(withName: "htSheepFold", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSheepFold"
        let p = WorldCoords3D.place(.wildMeadow)
        let pen = GeometryKit3D.sheepFoldPen()
        pen.position = SCNVector3(p.x + 7.0, 0, p.z - 6.0)
        group.addChildNode(pen)
        root.addChildNode(group)
    }

    // MARK: - WoolBales

    /// Soft woolbales accent.
    private static func addWoolBales(on root: SCNNode) {
        if root.childNode(withName: "htWoolBales", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWoolBales"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let bale = GeometryKit3D.woolBale(index: i)
            bale.position = SCNVector3(p.x + 5.5 + Float(i) * 0.7, 0, p.z - 4.5)
            group.addChildNode(bale)
        }
        root.addChildNode(group)
    }

    // MARK: - ShearingBench

    /// Soft shearingbench accent.
    private static func addShearingBench(on root: SCNNode) {
        if root.childNode(withName: "htShearingBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShearingBench"
        let p = WorldCoords3D.place(.wildMeadow)
        let bench = GeometryKit3D.shearingBench()
        bench.position = SCNVector3(p.x + 6.0, 0, p.z - 5.0)
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    // MARK: - LambCreep

    /// Soft lambcreep accent.
    private static func addLambCreep(on root: SCNNode) {
        if root.childNode(withName: "htLambCreep", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLambCreep"
        let p = WorldCoords3D.place(.wildMeadow)
        let creep = GeometryKit3D.lambCreepFeeder()
        creep.position = SCNVector3(p.x + 8.0, 0, p.z - 5.2)
        group.addChildNode(creep)
        root.addChildNode(group)
    }

    // MARK: - MineralBlock

    /// Soft mineralblock accent.
    private static func addMineralBlock(on root: SCNNode) {
        if root.childNode(withName: "htMineralBlock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMineralBlock"
        let p = WorldCoords3D.place(.wildMeadow)
        let block = GeometryKit3D.sheepMineralBlock()
        block.position = SCNVector3(p.x + 7.5, 0, p.z - 4.2)
        group.addChildNode(block)
        root.addChildNode(group)
    }

    // MARK: - WaterTrough

    /// Soft watertrough accent.
    private static func addWaterTrough(on root: SCNNode) {
        if root.childNode(withName: "htSheepTrough", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSheepTrough"
        let p = WorldCoords3D.place(.wildMeadow)
        let trough = GeometryKit3D.sheepWaterTrough()
        trough.position = SCNVector3(p.x + 8.5, 0, p.z - 6.5)
        group.addChildNode(trough)
        root.addChildNode(group)
    }

    // MARK: - HayRack

    /// Soft hayrack accent.
    private static func addHayRack(on root: SCNNode) {
        if root.childNode(withName: "htSheepHayRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSheepHayRack"
        let p = WorldCoords3D.place(.wildMeadow)
        let rack = GeometryKit3D.sheepHayRack()
        rack.position = SCNVector3(p.x + 6.5, 0, p.z - 7.0)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Shears

    /// Soft shears accent.
    private static func addShears(on root: SCNNode) {
        if root.childNode(withName: "htHandShears", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHandShears"
        let p = WorldCoords3D.place(.wildMeadow)
        let shears = GeometryKit3D.handShearsSet()
        shears.position = SCNVector3(p.x + 5.8, 0.85, p.z - 5.0)
        group.addChildNode(shears)
        root.addChildNode(group)
    }

    // MARK: - FoldGate

    /// Soft foldgate accent.
    private static func addFoldGate(on root: SCNNode) {
        if root.childNode(withName: "htFoldGate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFoldGate"
        let p = WorldCoords3D.place(.wildMeadow)
        let gate = GeometryKit3D.sheepFoldGate()
        gate.position = SCNVector3(p.x + 7.0, 0, p.z - 4.8)
        group.addChildNode(gate)
        root.addChildNode(group)
    }

    // MARK: - ShadeShelter

    /// Soft shadeshelter accent.
    private static func addShadeShelter(on root: SCNNode) {
        if root.childNode(withName: "htFoldShelter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFoldShelter"
        let p = WorldCoords3D.place(.wildMeadow)
        let shelter = GeometryKit3D.sheepShadeShelter()
        shelter.position = SCNVector3(p.x + 9.0, 0, p.z - 7.0)
        group.addChildNode(shelter)
        root.addChildNode(group)
    }

    // MARK: - SortingRace

    /// Soft sortingrace accent.
    private static func addSortingRace(on root: SCNNode) {
        if root.childNode(withName: "htSortingRace", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSortingRace"
        let p = WorldCoords3D.place(.wildMeadow)
        let race = GeometryKit3D.sheepSortingRace()
        race.position = SCNVector3(p.x + 5.0, 0, p.z - 6.0)
        group.addChildNode(race)
        root.addChildNode(group)
    }

    // MARK: - DippingTub

    /// Soft dippingtub accent.
    private static func addDippingTub(on root: SCNNode) {
        if root.childNode(withName: "htDippingTub", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDippingTub"
        let p = WorldCoords3D.place(.wildMeadow)
        let tub = GeometryKit3D.sheepDippingTub()
        tub.position = SCNVector3(p.x + 4.5, 0, p.z - 5.0)
        group.addChildNode(tub)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft ranch neutrals — no chrome.
    private static func polishSheepFoldMaterials(on root: SCNNode) {
        let names = [
            "htSheepFold", "htWoolBales", "htShearingBench", "htLambCreep",
            "htMineralBlock", "htSheepTrough", "htSheepHayRack", "htHandShears",
            "htFoldGate", "htFoldShelter", "htSortingRace", "htDippingTub",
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
