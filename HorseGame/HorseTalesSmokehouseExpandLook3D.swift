import SceneKit
import UIKit

/// Soft HT smokehouse expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSmokehouseExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addChimney(on: root)
        addRack(on: root)
        addMeat(on: root)
        addSmoke(on: root)
        addDoor(on: root)
        addWood(on: root)
        addHooks(on: root)
        addAsh(on: root)
        addVent(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishSmokehouseExpandMaterials(on: root)
    }

    private static func addChimney(on root: SCNNode) {
        if root.childNode(withName: "htSmokeChim", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeChim"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.smokehouseExpandChimney()
        c.position = SCNVector3(p.x - 3.2, 1.5, p.z + 2.0)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addRack(on root: SCNNode) {
        if root.childNode(withName: "htSmokeRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeRack"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let r = GeometryKit3D.smokehouseExpandRack(index: i)
            r.position = SCNVector3(p.x - 3.2, 0.6 + Float(i) * 0.35, p.z + 2.0)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addMeat(on root: SCNNode) {
        if root.childNode(withName: "htSmokeMeat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeMeat"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let m = GeometryKit3D.smokehouseExpandMeat(index: i)
            m.position = SCNVector3(p.x - 3.4 + Float(i) * 0.15, 0.9, p.z + 2.0)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addSmoke(on root: SCNNode) {
        if root.childNode(withName: "htSmokePuff", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokePuff"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.smokehouseExpandPuff(index: i)
            s.position = SCNVector3(p.x - 3.2, 2.0 + Float(i) * 0.15, p.z + 2.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addDoor(on root: SCNNode) {
        if root.childNode(withName: "htSmokeDoor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeDoor"
        let p = WorldCoords3D.place(.barn)
        let d = GeometryKit3D.smokehouseExpandDoor()
        d.position = SCNVector3(p.x - 3.2, 0.5, p.z + 2.4)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addWood(on root: SCNNode) {
        if root.childNode(withName: "htSmokeWood", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeWood"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let w = GeometryKit3D.smokehouseExpandWood(index: i)
            w.position = SCNVector3(p.x - 2.8 + Float(i) * 0.2, 0.08, p.z + 1.7)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addHooks(on root: SCNNode) {
        if root.childNode(withName: "htSmokeHooks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeHooks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let h = GeometryKit3D.smokehouseExpandHook(index: i)
            h.position = SCNVector3(p.x - 3.4 + Float(i) * 0.2, 1.3, p.z + 2.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addAsh(on root: SCNNode) {
        if root.childNode(withName: "htSmokeAsh", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeAsh"
        let p = WorldCoords3D.place(.barn)
        let a = GeometryKit3D.smokehouseExpandAsh()
        a.position = SCNVector3(p.x - 3.2, 0.02, p.z + 1.8)
        group.addChildNode(a); root.addChildNode(group)
    }

    private static func addVent(on root: SCNNode) {
        if root.childNode(withName: "htSmokeVent", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeVent"
        let p = WorldCoords3D.place(.barn)
        let v = GeometryKit3D.smokehouseExpandVent()
        v.position = SCNVector3(p.x - 3.2, 1.8, p.z + 2.0)
        group.addChildNode(v); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htSmokePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokePath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.smokehouseExpandPath(index: i)
            s.position = SCNVector3(p.x - 3.5 + Float(i) * 0.4, 0, p.z + 2.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htSmokeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.smokehouseExpandBase()
        b.position = SCNVector3(p.x - 3.2, 0, p.z + 2.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmokeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmokeShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.smokehouseExpandShadow()
        s.position = SCNVector3(p.x - 3.2, 0.01, p.z + 2.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishSmokehouseExpandMaterials(on root: SCNNode) {
        let prefixes = ["htSmoke"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.03
            }
        }
    }
}
