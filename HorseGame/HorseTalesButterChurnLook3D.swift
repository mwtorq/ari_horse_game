import SceneKit
import UIKit

/// Soft HT butter churn accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesButterChurnLook3D {

    static func applyAll(on root: SCNNode) {
        addBarrel(on: root)
        addLid(on: root)
        addPlunger(on: root)
        addHandle(on: root)
        addDash(on: root)
        addBowl(on: root)
        addCloth(on: root)
        addPaddle(on: root)
        addCrock(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishButterChurnMaterials(on: root)
    }

    private static func addBarrel(on root: SCNNode) {
        if root.childNode(withName: "htChurnBarrel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnBarrel"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.butterChurnBarrel()
        b.position = SCNVector3(p.x + 1.8, 0, p.z - 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htChurnLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnLid"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.butterChurnLid()
        l.position = SCNVector3(p.x + 1.8, 0.85, p.z - 1.5)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addPlunger(on root: SCNNode) {
        if root.childNode(withName: "htChurnPlunger", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnPlunger"
        let p = WorldCoords3D.place(.barn)
        let pl = GeometryKit3D.butterChurnPlunger()
        pl.position = SCNVector3(p.x + 1.8, 0.5, p.z - 1.5)
        group.addChildNode(pl); root.addChildNode(group)
    }

    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htChurnHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.butterChurnHandle()
        h.position = SCNVector3(p.x + 1.8, 1.35, p.z - 1.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addDash(on root: SCNNode) {
        if root.childNode(withName: "htChurnDash", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnDash"
        let p = WorldCoords3D.place(.barn)
        let d = GeometryKit3D.butterChurnDash()
        d.position = SCNVector3(p.x + 1.8, 0.25, p.z - 1.5)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addBowl(on root: SCNNode) {
        if root.childNode(withName: "htChurnBowl", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnBowl"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.butterChurnBowl()
        b.position = SCNVector3(p.x + 1.3, 0, p.z - 1.3)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addCloth(on root: SCNNode) {
        if root.childNode(withName: "htChurnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.butterChurnCloth()
        c.position = SCNVector3(p.x + 2.2, 0.02, p.z - 1.3)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addPaddle(on root: SCNNode) {
        if root.childNode(withName: "htChurnPaddle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnPaddle"
        let p = WorldCoords3D.place(.barn)
        let pad = GeometryKit3D.butterChurnPaddle()
        pad.position = SCNVector3(p.x + 2.3, 0.05, p.z - 1.6)
        group.addChildNode(pad); root.addChildNode(group)
    }

    private static func addCrock(on root: SCNNode) {
        if root.childNode(withName: "htChurnCrock", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnCrock"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.butterChurnCrock()
        c.position = SCNVector3(p.x + 1.4, 0, p.z - 1.8)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htChurnPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnPath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.butterChurnPath(index: i)
            s.position = SCNVector3(p.x + 1.4 + Float(i) * 0.4, 0, p.z - 1.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htChurnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.butterChurnBase()
        b.position = SCNVector3(p.x + 1.8, 0, p.z - 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htChurnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChurnShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.butterChurnShadow()
        s.position = SCNVector3(p.x + 1.8, 0.01, p.z - 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishButterChurnMaterials(on root: SCNNode) {
        let prefixes = ["htChurn"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.88 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
