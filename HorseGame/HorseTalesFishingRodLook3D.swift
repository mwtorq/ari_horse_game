import SceneKit
import UIKit

/// Soft HT FishingRod accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFishingRodLook3D {

    static func applyAll(on root: SCNNode) {
        addFishingRod(on: root)
        addFishReel(on: root)
        addFishLine(on: root)
        addFishHook(on: root)
        addFishRack(on: root)
        addFishBucket(on: root)
        addFishBait(on: root)
        addFishNet(on: root)
        addFishTackle(on: root)
        addFishFloat(on: root)
        addFishBase(on: root)
        addFishShadow(on: root)
        polishFishingRodMaterials(on: root)
    }

    private static func addFishingRod(on root: SCNNode) {
        if root.childNode(withName: "htFishingRod", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishingRod"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.fishingRodBlank()
        r.position = SCNVector3(p.x + 2.0, 0.5, p.z - 0.8)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addFishReel(on root: SCNNode) {
        if root.childNode(withName: "htFishReel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishReel"
        let p = WorldCoords3D.place(.beach)
        let reel = GeometryKit3D.fishingRodReel()
        reel.position = SCNVector3(p.x + 2.05, 0.45, p.z - 0.75)
        group.addChildNode(reel)
        root.addChildNode(group)
    }

    private static func addFishLine(on root: SCNNode) {
        if root.childNode(withName: "htFishLine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishLine"
        let p = WorldCoords3D.place(.beach)
        let line = GeometryKit3D.fishingRodLine()
        line.position = SCNVector3(p.x + 2.15, 0.7, p.z - 0.9)
        group.addChildNode(line)
        root.addChildNode(group)
    }

    private static func addFishHook(on root: SCNNode) {
        if root.childNode(withName: "htFishHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishHook"
        let p = WorldCoords3D.place(.beach)
        let h = GeometryKit3D.fishingRodHook()
        h.position = SCNVector3(p.x + 2.25, 0.25, p.z - 1.1)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addFishRack(on root: SCNNode) {
        if root.childNode(withName: "htFishRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishRack"
        let p = WorldCoords3D.place(.beach)
        let rack = GeometryKit3D.fishingRodRack()
        rack.position = SCNVector3(p.x + 1.7, 0.35, p.z - 0.6)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    private static func addFishBucket(on root: SCNNode) {
        if root.childNode(withName: "htFishBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishBucket"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.fishingRodBucket()
        b.position = SCNVector3(p.x + 1.5, 0.12, p.z - 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addFishBait(on root: SCNNode) {
        if root.childNode(withName: "htFishBait", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishBait"
        let p = WorldCoords3D.place(.beach)
        let bait = GeometryKit3D.fishingRodBait()
        bait.position = SCNVector3(p.x + 1.55, 0.28, p.z - 0.9)
        group.addChildNode(bait)
        root.addChildNode(group)
    }

    private static func addFishNet(on root: SCNNode) {
        if root.childNode(withName: "htFishNet", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishNet"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.fishingRodNet()
        n.position = SCNVector3(p.x + 2.3, 0.2, p.z - 0.5)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addFishTackle(on root: SCNNode) {
        if root.childNode(withName: "htFishTackle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishTackle"
        let p = WorldCoords3D.place(.beach)
        let t = GeometryKit3D.fishingRodTackle()
        t.position = SCNVector3(p.x + 1.85, 0.08, p.z - 0.45)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addFishFloat(on root: SCNNode) {
        if root.childNode(withName: "htFishFloat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishFloat"
        let p = WorldCoords3D.place(.beach)
        let f = GeometryKit3D.fishingRodFloat()
        f.position = SCNVector3(p.x + 2.2, 0.55, p.z - 1.0)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addFishBase(on root: SCNNode) {
        if root.childNode(withName: "htFishBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.fishingRodBase()
        b.position = SCNVector3(p.x + 1.9, 0.02, p.z - 0.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addFishShadow(on root: SCNNode) {
        if root.childNode(withName: "htFishShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFishShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.fishingRodShadow()
        sh.position = SCNVector3(p.x + 1.9, 0.005, p.z - 0.7)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishFishingRodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
