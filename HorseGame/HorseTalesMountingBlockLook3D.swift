import SceneKit
import UIKit

/// Soft HT mountingblock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMountingBlockLook3D {

    static func applyAll(on root: SCNNode) {
        addSteps(on: root)
        addRail(on: root)
        addPads(on: root)
        addScraper(on: root)
        addLantern(on: root)
        addHooks(on: root)
        addLead(on: root)
        addMat(on: root)
        addPots(on: root)
        addPath(on: root)
        addShadow(on: root)
        addPlate(on: root)
        polishMountingBlockMaterials(on: root)
    

    }
    private static func addSteps(on root: SCNNode) {
        if root.childNode(withName: "htMountSteps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountSteps"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.mountingBlockSteps()
        s.position = SCNVector3(p.x + 2.5, 0, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addRail(on root: SCNNode) {
        if root.childNode(withName: "htMountRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountRail"
        let p = WorldCoords3D.place(.pasture)
        let r = GeometryKit3D.mountingBlockRail()
        r.position = SCNVector3(p.x + 2.9, 0, p.z + 1.5)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addPads(on root: SCNNode) {
        if root.childNode(withName: "htMountPads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountPads"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let pad = GeometryKit3D.mountingBlockPad(index: i)
            pad.position = SCNVector3(p.x + 2.3 + Float(i) * 0.2, Float(i) * 0.22 + 0.22, p.z + 1.5)
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    

    }
    private static func addScraper(on root: SCNNode) {
        if root.childNode(withName: "htMountScraper", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountScraper"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.mountingBlockBootScraper()
        s.position = SCNVector3(p.x + 2.0, 0, p.z + 1.8)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htMountLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountLantern"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.mountingBlockLantern()
        l.position = SCNVector3(p.x + 3.1, 0.7, p.z + 1.3)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addHooks(on root: SCNNode) {
        if root.childNode(withName: "htMountHooks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountHooks"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let h = GeometryKit3D.mountingBlockHook(index: i)
            h.position = SCNVector3(p.x + 2.9, 0.5 + Float(i) * 0.2, p.z + 1.35)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addLead(on root: SCNNode) {
        if root.childNode(withName: "htMountLead", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountLead"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.mountingBlockLeadRope()
        l.position = SCNVector3(p.x + 2.9, 0.7, p.z + 1.35)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htMountMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountMat"
        let p = WorldCoords3D.place(.pasture)
        let m = GeometryKit3D.mountingBlockMat()
        m.position = SCNVector3(p.x + 2.5, 0, p.z + 2.1)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addPots(on root: SCNNode) {
        if root.childNode(withName: "htMountPots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountPots"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let pot = GeometryKit3D.mountingBlockFlowerPot(index: i)
            pot.position = SCNVector3(p.x + 2.0 + Float(i) * 1.0, 0, p.z + 1.1)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htMountPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountPath"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let s = GeometryKit3D.mountingBlockPathStone(index: i)
            s.position = SCNVector3(p.x + 2.5, 0, p.z + 2.5 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htMountShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountShadow"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.mountingBlockShadow()
        s.position = SCNVector3(p.x + 2.5, 0.01, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addPlate(on root: SCNNode) {
        if root.childNode(withName: "htMountPlate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountPlate"
        let p = WorldCoords3D.place(.pasture)
        let pl = GeometryKit3D.mountingBlockNamePlate()
        pl.position = SCNVector3(p.x + 2.5, 0.4, p.z + 1.2)
        group.addChildNode(pl)
        root.addChildNode(group)
    

    }
    private static func polishMountingBlockMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htMountSteps",
            "htMountRail",
            "htMountPads",
            "htMountScraper",
            "htMountLantern",
            "htMountHooks",
            "htMountLead",
            "htMountMat",
            "htMountPots",
            "htMountPath",
            "htMountShadow",
            "htMountPlate",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
