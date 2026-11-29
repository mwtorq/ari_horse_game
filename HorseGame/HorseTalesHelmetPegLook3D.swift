import SceneKit
import UIKit

/// Soft HT helmetpeg accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHelmetPegLook3D {

    static func applyAll(on root: SCNNode) {
        addPost(on: root)
        addArms(on: root)
        addHelmets(on: root)
        addBase(on: root)
        addStraps(on: root)
        addGloves(on: root)
        addCrop(on: root)
        addPinny(on: root)
        addShelf(on: root)
        addHairNet(on: root)
        addSign(on: root)
        addShadow(on: root)
        polishHelmetPegMaterials(on: root)
    

    }
    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htHelmetPost", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetPost"
        let p = WorldCoords3D.place(.jumpArena)
        let p0 = GeometryKit3D.helmetPegPost()
        p0.position = SCNVector3(p.x + 3.0, 0, p.z - 2.0)
        group.addChildNode(p0)
        root.addChildNode(group)
    

    }
    private static func addArms(on root: SCNNode) {
        if root.childNode(withName: "htHelmetArms", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetArms"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<3 {
            let a = GeometryKit3D.helmetPegArm(index: i)
            a.position = SCNVector3(p.x + 3.0, 0.9 + Float(i) * 0.25, p.z - 2.0)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    

    }
    private static func addHelmets(on root: SCNNode) {
        if root.childNode(withName: "htHelmetsOnPeg", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetsOnPeg"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<3 {
            let h = GeometryKit3D.helmetOnPeg(index: i)
            h.position = SCNVector3(p.x + 3.2, 0.95 + Float(i) * 0.25, p.z - 2.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htHelmetBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetBase"
        let p = WorldCoords3D.place(.jumpArena)
        let b = GeometryKit3D.helmetPegBase()
        b.position = SCNVector3(p.x + 3.0, 0, p.z - 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addStraps(on root: SCNNode) {
        if root.childNode(withName: "htHelmetStraps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetStraps"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let s = GeometryKit3D.helmetChinstrap(index: i)
            s.position = SCNVector3(p.x + 3.2, 0.85 + Float(i) * 0.25, p.z - 1.95)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addGloves(on root: SCNNode) {
        if root.childNode(withName: "htHelmetGloves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetGloves"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let g = GeometryKit3D.helmetGlove(index: i)
            g.position = SCNVector3(p.x + 2.7 + Float(i) * 0.15, 0.02, p.z - 1.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    

    }
    private static func addCrop(on root: SCNNode) {
        if root.childNode(withName: "htHelmetCrop", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetCrop"
        let p = WorldCoords3D.place(.jumpArena)
        let c = GeometryKit3D.helmetCrop()
        c.position = SCNVector3(p.x + 2.6, 0, p.z - 2.0)
        c.eulerAngles.z = 0.15
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addPinny(on root: SCNNode) {
        if root.childNode(withName: "htHelmetPinny", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetPinny"
        let p = WorldCoords3D.place(.jumpArena)
        let pn = GeometryKit3D.helmetNumberPinny()
        pn.position = SCNVector3(p.x + 3.0, 0.5, p.z - 1.85)
        group.addChildNode(pn)
        root.addChildNode(group)
    

    }
    private static func addShelf(on root: SCNNode) {
        if root.childNode(withName: "htHelmetShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetShelf"
        let p = WorldCoords3D.place(.jumpArena)
        let s = GeometryKit3D.helmetPegShelf()
        s.position = SCNVector3(p.x + 3.0, 0.4, p.z - 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addHairNet(on root: SCNNode) {
        if root.childNode(withName: "htHelmetHairNet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetHairNet"
        let p = WorldCoords3D.place(.jumpArena)
        let h = GeometryKit3D.helmetHairNet()
        h.position = SCNVector3(p.x + 3.15, 0.45, p.z - 2.0)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htHelmetSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetSign"
        let p = WorldCoords3D.place(.jumpArena)
        let s = GeometryKit3D.helmetPegSign()
        s.position = SCNVector3(p.x + 3.0, 1.5, p.z - 1.9)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htHelmetShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHelmetShadow"
        let p = WorldCoords3D.place(.jumpArena)
        let s = GeometryKit3D.helmetPegShadow()
        s.position = SCNVector3(p.x + 3.0, 0.01, p.z - 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishHelmetPegMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htHelmetPost",
            "htHelmetArms",
            "htHelmetsOnPeg",
            "htHelmetBase",
            "htHelmetStraps",
            "htHelmetGloves",
            "htHelmetCrop",
            "htHelmetPinny",
            "htHelmetShelf",
            "htHelmetHairNet",
            "htHelmetSign",
            "htHelmetShadow",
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
