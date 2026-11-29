import SceneKit
import UIKit

/// Soft HT granary accents near barn — raised bin, auger, chutes, cats, bags, vents.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGranaryLook3D {

    static func applyAll(on root: SCNNode) {
        addRaisedBin(on: root)
        addAuger(on: root)
        addChute(on: root)
        addGrainBags(on: root)
        addCatWalk(on: root)
        addRoofVents(on: root)
        addWeighScale(on: root)
        addMoistureProbe(on: root)
        addSpillPads(on: root)
        addBinLadder(on: root)
        addManhole(on: root)
        addDustCollector(on: root)
        polishGranaryMaterials(on: root)
    }

    private static func addRaisedBin(on root: SCNNode) {
        if root.childNode(withName: "htGranaryBin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGranaryBin"
        let p = WorldCoords3D.place(.barn)
        let bin = GeometryKit3D.granaryRaisedBin()
        bin.position = SCNVector3(p.x - 10.0, 0, p.z - 5.0)
        group.addChildNode(bin); root.addChildNode(group)
    }

    private static func addAuger(on root: SCNNode) {
        if root.childNode(withName: "htGrainAuger", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainAuger"
        let p = WorldCoords3D.place(.barn)
        let auger = GeometryKit3D.grainAuger()
        auger.position = SCNVector3(p.x - 8.5, 0, p.z - 5.0)
        group.addChildNode(auger); root.addChildNode(group)
    }

    private static func addChute(on root: SCNNode) {
        if root.childNode(withName: "htGrainChute", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainChute"
        let p = WorldCoords3D.place(.barn)
        let chute = GeometryKit3D.granaryUnloadChute()
        chute.position = SCNVector3(p.x - 10.0, 0.8, p.z - 3.8)
        group.addChildNode(chute); root.addChildNode(group)
    }

    private static func addGrainBags(on root: SCNNode) {
        if root.childNode(withName: "htGrainBags", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainBags"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let bag = GeometryKit3D.flourSack(index: i)
            bag.position = SCNVector3(p.x - 8.0 + Float(i) * 0.4, 0, p.z - 3.5)
            group.addChildNode(bag)
        }
        root.addChildNode(group)
    }

    private static func addCatWalk(on root: SCNNode) {
        if root.childNode(withName: "htCatWalk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCatWalk"
        let p = WorldCoords3D.place(.barn)
        let walk = GeometryKit3D.granaryCatwalk()
        walk.position = SCNVector3(p.x - 10.0, 2.5, p.z - 5.0)
        group.addChildNode(walk); root.addChildNode(group)
    }

    private static func addRoofVents(on root: SCNNode) {
        if root.childNode(withName: "htGranaryVents", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGranaryVents"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let vent = GeometryKit3D.granaryRoofVent()
            vent.position = SCNVector3(p.x - 10.5 + Float(i) * 0.6, 3.8, p.z - 5.0)
            group.addChildNode(vent)
        }
        root.addChildNode(group)
    }

    private static func addWeighScale(on root: SCNNode) {
        if root.childNode(withName: "htWeighScale", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeighScale"
        let p = WorldCoords3D.place(.barn)
        let scale = GeometryKit3D.grainWeighScale()
        scale.position = SCNVector3(p.x - 7.5, 0, p.z - 4.2)
        group.addChildNode(scale); root.addChildNode(group)
    }

    private static func addMoistureProbe(on root: SCNNode) {
        if root.childNode(withName: "htMoistureProbe", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMoistureProbe"
        let p = WorldCoords3D.place(.barn)
        let probe = GeometryKit3D.grainMoistureProbe()
        probe.position = SCNVector3(p.x - 9.5, 1.5, p.z - 4.2)
        group.addChildNode(probe); root.addChildNode(group)
    }

    private static func addSpillPads(on root: SCNNode) {
        if root.childNode(withName: "htSpillPads", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpillPads"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let pad = GeometryKit3D.grainSpillPad(index: i)
            pad.position = SCNVector3(p.x - 9.0 + Float(i) * 0.7, 0.02, p.z - 3.2)
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    private static func addBinLadder(on root: SCNNode) {
        if root.childNode(withName: "htBinLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBinLadder"
        let p = WorldCoords3D.place(.barn)
        let ladder = GeometryKit3D.cribLadder()
        ladder.position = SCNVector3(p.x - 11.0, 0, p.z - 5.0)
        group.addChildNode(ladder); root.addChildNode(group)
    }

    private static func addManhole(on root: SCNNode) {
        if root.childNode(withName: "htBinManhole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBinManhole"
        let p = WorldCoords3D.place(.barn)
        let hole = GeometryKit3D.granaryManhole()
        hole.position = SCNVector3(p.x - 10.0, 3.5, p.z - 5.0)
        group.addChildNode(hole); root.addChildNode(group)
    }

    private static func addDustCollector(on root: SCNNode) {
        if root.childNode(withName: "htDustCollector", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDustCollector"
        let p = WorldCoords3D.place(.barn)
        let dust = GeometryKit3D.grainDustCollector()
        dust.position = SCNVector3(p.x - 11.5, 0, p.z - 4.0)
        group.addChildNode(dust); root.addChildNode(group)
    }

    private static func polishGranaryMaterials(on root: SCNNode) {
        let names = [
            "htGranaryBin", "htGrainAuger", "htGrainChute", "htGrainBags",
            "htCatWalk", "htGranaryVents", "htWeighScale", "htMoistureProbe",
            "htSpillPads", "htBinLadder", "htBinManhole", "htDustCollector",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.9)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
