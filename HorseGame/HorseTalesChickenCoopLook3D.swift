import SceneKit
import UIKit

/// Soft HT chicken coop accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesChickenCoopLook3D {

    static func applyAll(on root: SCNNode) {
        addCoopHouse(on: root)
        addNestBoxes(on: root)
        addRunFence(on: root)
        addFeedTrough(on: root)
        addWaterer(on: root)
        addDustBath(on: root)
        addRoostBars(on: root)
        addEggBasket(on: root)
        addScratchGrain(on: root)
        addCoopRamp(on: root)
        addBroodyBox(on: root)
        addGritHopper(on: root)
        polishChickenCoopMaterials(on: root)
    }

    // MARK: - CoopHouse

    /// Soft coophouse accent.
    private static func addCoopHouse(on root: SCNNode) {
        if root.childNode(withName: "htChickenCoop", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChickenCoop"
        let p = WorldCoords3D.place(.pasture)
        let coop = GeometryKit3D.chickenCoopHouse()
        coop.position = SCNVector3(p.x - 6.0, 0, p.z + 5.0)
        group.addChildNode(coop)
        root.addChildNode(group)
    }

    // MARK: - NestBoxes

    /// Soft nestboxes accent.
    private static func addNestBoxes(on root: SCNNode) {
        if root.childNode(withName: "htNestBoxes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htNestBoxes"
        let p = WorldCoords3D.place(.pasture)
        let nests = GeometryKit3D.coopNestBoxes()
        nests.position = SCNVector3(p.x - 6.0, 0.6, p.z + 4.2)
        group.addChildNode(nests)
        root.addChildNode(group)
    }

    // MARK: - RunFence

    /// Soft runfence accent.
    private static func addRunFence(on root: SCNNode) {
        if root.childNode(withName: "htCoopRun", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoopRun"
        let p = WorldCoords3D.place(.pasture)
        let run = GeometryKit3D.chickenRunFence()
        run.position = SCNVector3(p.x - 5.0, 0, p.z + 6.0)
        group.addChildNode(run)
        root.addChildNode(group)
    }

    // MARK: - FeedTrough

    /// Soft feedtrough accent.
    private static func addFeedTrough(on root: SCNNode) {
        if root.childNode(withName: "htHenFeed", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHenFeed"
        let p = WorldCoords3D.place(.pasture)
        let trough = GeometryKit3D.henFeedTrough()
        trough.position = SCNVector3(p.x - 4.5, 0, p.z + 5.2)
        group.addChildNode(trough)
        root.addChildNode(group)
    }

    // MARK: - Waterer

    /// Soft waterer accent.
    private static func addWaterer(on root: SCNNode) {
        if root.childNode(withName: "htHenWaterer", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHenWaterer"
        let p = WorldCoords3D.place(.pasture)
        let waterer = GeometryKit3D.henWaterer()
        waterer.position = SCNVector3(p.x - 4.0, 0, p.z + 5.8)
        group.addChildNode(waterer)
        root.addChildNode(group)
    }

    // MARK: - DustBath

    /// Soft dustbath accent.
    private static func addDustBath(on root: SCNNode) {
        if root.childNode(withName: "htDustBath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDustBath"
        let p = WorldCoords3D.place(.pasture)
        let bath = GeometryKit3D.henDustBath()
        bath.position = SCNVector3(p.x - 5.5, 0, p.z + 6.8)
        group.addChildNode(bath)
        root.addChildNode(group)
    }

    // MARK: - RoostBars

    /// Soft roostbars accent.
    private static func addRoostBars(on root: SCNNode) {
        if root.childNode(withName: "htRoostBars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoostBars"
        let p = WorldCoords3D.place(.pasture)
        let roost = GeometryKit3D.coopRoostBars()
        roost.position = SCNVector3(p.x - 6.2, 0.9, p.z + 5.0)
        group.addChildNode(roost)
        root.addChildNode(group)
    }

    // MARK: - EggBasket

    /// Soft eggbasket accent.
    private static func addEggBasket(on root: SCNNode) {
        if root.childNode(withName: "htEggBasket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htEggBasket"
        let p = WorldCoords3D.place(.pasture)
        let basket = GeometryKit3D.eggCollectBasket()
        basket.position = SCNVector3(p.x - 5.2, 0, p.z + 4.5)
        group.addChildNode(basket)
        root.addChildNode(group)
    }

    // MARK: - ScratchGrain

    /// Soft scratchgrain accent.
    private static func addScratchGrain(on root: SCNNode) {
        if root.childNode(withName: "htScratchGrain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScratchGrain"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let scratch = GeometryKit3D.scratchGrainScatter(index: i)
            scratch.position = SCNVector3(p.x - 4.8 + Float(i) * 0.5, 0.02, p.z + 6.3)
            group.addChildNode(scratch)
        }
        root.addChildNode(group)
    }

    // MARK: - CoopRamp

    /// Soft coopramp accent.
    private static func addCoopRamp(on root: SCNNode) {
        if root.childNode(withName: "htCoopRamp", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoopRamp"
        let p = WorldCoords3D.place(.pasture)
        let ramp = GeometryKit3D.coopEntryRamp()
        ramp.position = SCNVector3(p.x - 5.3, 0, p.z + 5.0)
        group.addChildNode(ramp)
        root.addChildNode(group)
    }

    // MARK: - BroodyBox

    /// Soft broodybox accent.
    private static func addBroodyBox(on root: SCNNode) {
        if root.childNode(withName: "htBroodyBox", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBroodyBox"
        let p = WorldCoords3D.place(.pasture)
        let box = GeometryKit3D.broodyHenBox()
        box.position = SCNVector3(p.x - 6.8, 0, p.z + 4.5)
        group.addChildNode(box)
        root.addChildNode(group)
    }

    // MARK: - GritHopper

    /// Soft grithopper accent.
    private static func addGritHopper(on root: SCNNode) {
        if root.childNode(withName: "htGritHopper", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGritHopper"
        let p = WorldCoords3D.place(.pasture)
        let grit = GeometryKit3D.henGritHopper()
        grit.position = SCNVector3(p.x - 4.2, 0, p.z + 4.8)
        group.addChildNode(grit)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft ranch neutrals — no chrome.
    private static func polishChickenCoopMaterials(on root: SCNNode) {
        let names = [
            "htChickenCoop", "htNestBoxes", "htCoopRun", "htHenFeed",
            "htHenWaterer", "htDustBath", "htRoostBars", "htEggBasket",
            "htScratchGrain", "htCoopRamp", "htBroodyBox", "htGritHopper",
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
