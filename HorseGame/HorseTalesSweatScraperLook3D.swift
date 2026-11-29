import SceneKit
import UIKit

/// Soft HT sweatscraper accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSweatScraperLook3D {

    static func applyAll(on root: SCNNode) {
        addBlade(on: root)
        addHandle(on: root)
        addHook(on: root)
        addRack(on: root)
        addDrips(on: root)
        addTowels(on: root)
        addShedding(on: root)
        addCurry(on: root)
        addSpray(on: root)
        addPeg(on: root)
        addMat(on: root)
        addShadow(on: root)
        polishSweatScraperMaterials(on: root)
    

    }
    private static func addBlade(on root: SCNNode) {
        if root.childNode(withName: "htSweatBlade", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatBlade"
        let p = WorldCoords3D.place(.washRack)
        let b = GeometryKit3D.sweatScraperBlade()
        b.position = SCNVector3(p.x + 2.0, 1.0, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htSweatHandle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatHandle"
        let p = WorldCoords3D.place(.washRack)
        let h = GeometryKit3D.sweatScraperHandle()
        h.position = SCNVector3(p.x + 2.0, 1.0, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addHook(on root: SCNNode) {
        if root.childNode(withName: "htSweatHook", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatHook"
        let p = WorldCoords3D.place(.washRack)
        let h = GeometryKit3D.sweatScraperHook()
        h.position = SCNVector3(p.x + 2.0, 1.1, p.z + 0.45)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addRack(on root: SCNNode) {
        if root.childNode(withName: "htSweatRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatRack"
        let p = WorldCoords3D.place(.washRack)
        let r = GeometryKit3D.sweatScraperRack()
        r.position = SCNVector3(p.x + 2.0, 0.95, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addDrips(on root: SCNNode) {
        if root.childNode(withName: "htSweatDrips", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatDrips"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<4 {
            let d = GeometryKit3D.sweatDrip(index: i)
            d.position = SCNVector3(p.x + 2.0 + Float(i) * 0.08 - 0.12, 0.5 - Float(i) * 0.1, p.z + 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    

    }
    private static func addTowels(on root: SCNNode) {
        if root.childNode(withName: "htSweatTowels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatTowels"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let t = GeometryKit3D.sweatTowel(index: i)
            t.position = SCNVector3(p.x + 2.3, Float(i) * 0.05, p.z + 0.7)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    

    }
    private static func addShedding(on root: SCNNode) {
        if root.childNode(withName: "htSweatShedding", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatShedding"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.sweatSheddingBlade()
        s.position = SCNVector3(p.x + 1.7, 1.0, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addCurry(on root: SCNNode) {
        if root.childNode(withName: "htSweatCurry", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatCurry"
        let p = WorldCoords3D.place(.washRack)
        let c = GeometryKit3D.sweatCurry()
        c.position = SCNVector3(p.x + 2.2, 1.0, p.z + 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addSpray(on root: SCNNode) {
        if root.childNode(withName: "htSweatSpray", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatSpray"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.sweatSpray()
        s.position = SCNVector3(p.x + 2.4, 0, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addPeg(on root: SCNNode) {
        if root.childNode(withName: "htSweatPeg", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatPeg"
        let p = WorldCoords3D.place(.washRack)
        let peg = GeometryKit3D.sweatPeg()
        peg.position = SCNVector3(p.x + 2.0, 0, p.z + 0.5)
        group.addChildNode(peg)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htSweatMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatMat"
        let p = WorldCoords3D.place(.washRack)
        let m = GeometryKit3D.sweatMat()
        m.position = SCNVector3(p.x + 2.0, 0, p.z + 0.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htSweatShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSweatShadow"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.sweatScraperShadow()
        s.position = SCNVector3(p.x + 2.0, 0.01, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishSweatScraperMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htSweatBlade",
            "htSweatHandle",
            "htSweatHook",
            "htSweatRack",
            "htSweatDrips",
            "htSweatTowels",
            "htSweatShedding",
            "htSweatCurry",
            "htSweatSpray",
            "htSweatPeg",
            "htSweatMat",
            "htSweatShadow",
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
