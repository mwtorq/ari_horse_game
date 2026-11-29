import SceneKit
import UIKit

/// Soft HT jumpstandard accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesJumpStandardLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addCups(on: root)
        addRail(on: root)
        addWings(on: root)
        addFlowers(on: root)
        addNumber(on: root)
        addGround(on: root)
        addFlags(on: root)
        addBases(on: root)
        addFiller(on: root)
        addPins(on: root)
        addShadow(on: root)
        polishJumpStandardMaterials(on: root)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htJumpPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpPosts"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let p0 = GeometryKit3D.jumpStandardPost()
            p0.position = SCNVector3(p.x + (i == 0 ? -1.5 : 1.5), 0, p.z - 2.0)
            group.addChildNode(p0)
        }
        root.addChildNode(group)
    

    }
    private static func addCups(on root: SCNNode) {
        if root.childNode(withName: "htJumpCups", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpCups"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<4 {
            let c = GeometryKit3D.jumpStandardCup(index: i)
            let side: Float = i < 2 ? -1.5 : 1.5
            c.position = SCNVector3(p.x + side, 0.5 + Float(i % 2) * 0.35, p.z - 2.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addRail(on root: SCNNode) {
        if root.childNode(withName: "htJumpRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpRail"
        let p = WorldCoords3D.place(.jumpArena)
        let r = GeometryKit3D.jumpStandardRail()
        r.position = SCNVector3(p.x, 0, p.z - 2.0)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addWings(on root: SCNNode) {
        if root.childNode(withName: "htJumpWings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpWings"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let w = GeometryKit3D.jumpStandardWing()
            w.position = SCNVector3(p.x + (i == 0 ? -1.7 : 1.7), 0, p.z - 2.0)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    

    }
    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htJumpFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpFlowers"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let f = GeometryKit3D.jumpStandardFlowerBox(index: i)
            f.position = SCNVector3(p.x + (i == 0 ? -2.2 : 2.2), 0, p.z - 2.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addNumber(on root: SCNNode) {
        if root.childNode(withName: "htJumpNumber", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpNumber"
        let p = WorldCoords3D.place(.jumpArena)
        let n = GeometryKit3D.jumpStandardNumber()
        n.position = SCNVector3(p.x - 1.5, 1.5, p.z - 1.9)
        group.addChildNode(n)
        root.addChildNode(group)
    

    }
    private static func addGround(on root: SCNNode) {
        if root.childNode(withName: "htJumpGround", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpGround"
        let p = WorldCoords3D.place(.jumpArena)
        let g = GeometryKit3D.jumpStandardGroundLine()
        g.position = SCNVector3(p.x, 0, p.z - 1.5)
        group.addChildNode(g)
        root.addChildNode(group)
    

    }
    private static func addFlags(on root: SCNNode) {
        if root.childNode(withName: "htJumpFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpFlags"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let f = GeometryKit3D.jumpStandardFlag(index: i)
            f.position = SCNVector3(p.x + (i == 0 ? -1.5 : 1.5), 1.5, p.z - 2.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addBases(on root: SCNNode) {
        if root.childNode(withName: "htJumpBases", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpBases"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let b = GeometryKit3D.jumpStandardBase()
            b.position = SCNVector3(p.x + (i == 0 ? -1.5 : 1.5), 0, p.z - 2.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addFiller(on root: SCNNode) {
        if root.childNode(withName: "htJumpFiller", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpFiller"
        let p = WorldCoords3D.place(.jumpArena)
        let f = GeometryKit3D.jumpStandardFiller()
        f.position = SCNVector3(p.x, 0.4, p.z - 2.0)
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addPins(on root: SCNNode) {
        if root.childNode(withName: "htJumpPins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpPins"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let pin = GeometryKit3D.jumpStandardPin(index: i)
            pin.position = SCNVector3(p.x + (i == 0 ? -1.5 : 1.5), 0.8, p.z - 1.95)
            group.addChildNode(pin)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htJumpShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpShadow"
        let p = WorldCoords3D.place(.jumpArena)
        let s = GeometryKit3D.jumpStandardShadow()
        s.position = SCNVector3(p.x, 0.01, p.z - 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishJumpStandardMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htJumpPosts",
            "htJumpCups",
            "htJumpRail",
            "htJumpWings",
            "htJumpFlowers",
            "htJumpNumber",
            "htJumpGround",
            "htJumpFlags",
            "htJumpBases",
            "htJumpFiller",
            "htJumpPins",
            "htJumpShadow",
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
