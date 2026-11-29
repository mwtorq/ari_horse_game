import SceneKit
import UIKit

/// Soft HT milk can accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMilkCanLook3D {

    static func applyAll(on root: SCNNode) {
        addBody(on: root)
        addLid(on: root)
        addHandle(on: root)
        addSpout(on: root)
        addCrate(on: root)
        addChurn(on: root)
        addPail(on: root)
        addStool(on: root)
        addHay(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishMilkCanMaterials(on: root)
    }

    private static func addBody(on root: SCNNode) {
        if root.childNode(withName: "htMilkBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkBody"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.milkCanBody()
        b.position = SCNVector3(p.x - 2.0, 0, p.z + 1.2)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htMilkLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkLid"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.milkCanLid()
        l.position = SCNVector3(p.x - 2.0, 0.85, p.z + 1.2)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htMilkHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.milkCanHandle()
        h.position = SCNVector3(p.x - 2.0, 0.7, p.z + 1.2)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addSpout(on root: SCNNode) {
        if root.childNode(withName: "htMilkSpout", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkSpout"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.milkCanSpout()
        s.position = SCNVector3(p.x - 1.85, 0.55, p.z + 1.2)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addCrate(on root: SCNNode) {
        if root.childNode(withName: "htMilkCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkCrate"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.milkCanCrate()
        c.position = SCNVector3(p.x - 2.6, 0, p.z + 1.0)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addChurn(on root: SCNNode) {
        if root.childNode(withName: "htMilkChurn", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkChurn"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.milkCanChurn()
        c.position = SCNVector3(p.x - 1.4, 0, p.z + 1.0)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addPail(on root: SCNNode) {
        if root.childNode(withName: "htMilkPail", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkPail"
        let p = WorldCoords3D.place(.barn)
        let pail = GeometryKit3D.milkCanPail()
        pail.position = SCNVector3(p.x - 2.3, 0, p.z + 1.5)
        group.addChildNode(pail); root.addChildNode(group)
    }

    private static func addStool(on root: SCNNode) {
        if root.childNode(withName: "htMilkStool", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkStool"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.milkCanStool()
        s.position = SCNVector3(p.x - 1.7, 0, p.z + 1.6)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addHay(on root: SCNNode) {
        if root.childNode(withName: "htMilkHay", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkHay"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let h = GeometryKit3D.milkCanHay(index: i)
            h.position = SCNVector3(p.x - 2.5 + Float(i) * 0.25, 0.05, p.z + 0.7)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htMilkPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkPath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.milkCanPath(index: i)
            s.position = SCNVector3(p.x - 2.4 + Float(i) * 0.4, 0, p.z + 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htMilkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.milkCanBase()
        b.position = SCNVector3(p.x - 2.0, 0, p.z + 1.2)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htMilkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMilkShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.milkCanShadow()
        s.position = SCNVector3(p.x - 2.0, 0.01, p.z + 1.2)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishMilkCanMaterials(on root: SCNNode) {
        let prefixes = ["htMilk"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.55 }
                mat.metalness.contents = 0.35
            }
        }
    }
}
