import SceneKit
import UIKit

/// Soft HT lantern post accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLanternPostLook3D {

    static func applyAll(on root: SCNNode) {
        addPole(on: root)
        addCage(on: root)
        addFlame(on: root)
        addArm(on: root)
        addGlass(on: root)
        addIvy(on: root)
        addBaseRing(on: root)
        addHook(on: root)
        addGlow(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishLanternPostMaterials(on: root)
    }

    private static func addPole(on root: SCNNode) {
        if root.childNode(withName: "htLampPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampPole"
        let p = WorldCoords3D.place(.lawn)
        let pole = GeometryKit3D.lanternPostPole()
        pole.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        group.addChildNode(pole); root.addChildNode(group)
    }

    private static func addCage(on root: SCNNode) {
        if root.childNode(withName: "htLampCage", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampCage"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.lanternPostCage()
        c.position = SCNVector3(p.x + 2.9, 2.0, p.z - 1.5)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addFlame(on root: SCNNode) {
        if root.childNode(withName: "htLampFlame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampFlame"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.lanternPostFlame()
        f.position = SCNVector3(p.x + 2.9, 2.05, p.z - 1.5)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addArm(on root: SCNNode) {
        if root.childNode(withName: "htLampArm", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampArm"
        let p = WorldCoords3D.place(.lawn)
        let a = GeometryKit3D.lanternPostArm()
        a.position = SCNVector3(p.x + 2.7, 2.1, p.z - 1.5)
        group.addChildNode(a); root.addChildNode(group)
    }

    private static func addGlass(on root: SCNNode) {
        if root.childNode(withName: "htLampGlass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampGlass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let g = GeometryKit3D.lanternPostGlass(index: i)
            g.position = SCNVector3(p.x + 2.9, 2.0, p.z - 1.5)
            g.eulerAngles.y = Float(i) * (.pi / 2)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addIvy(on root: SCNNode) {
        if root.childNode(withName: "htLampIvy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampIvy"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let ivy = GeometryKit3D.lanternPostIvy(index: i)
            ivy.position = SCNVector3(p.x + 2.55, 0.4 + Float(i) * 0.4, p.z - 1.45)
            group.addChildNode(ivy)
        }
        root.addChildNode(group)
    }

    private static func addBaseRing(on root: SCNNode) {
        if root.childNode(withName: "htLampRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampRing"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.lanternPostRing()
        r.position = SCNVector3(p.x + 2.5, 0.05, p.z - 1.5)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addHook(on root: SCNNode) {
        if root.childNode(withName: "htLampHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampHook"
        let p = WorldCoords3D.place(.lawn)
        let h = GeometryKit3D.lanternPostHook()
        h.position = SCNVector3(p.x + 2.9, 2.25, p.z - 1.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addGlow(on root: SCNNode) {
        if root.childNode(withName: "htLampGlow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampGlow"
        let p = WorldCoords3D.place(.lawn)
        let g = GeometryKit3D.lanternPostGlow()
        g.position = SCNVector3(p.x + 2.9, 2.05, p.z - 1.5)
        group.addChildNode(g); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htLampPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampPath"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.lanternPostPath(index: i)
            s.position = SCNVector3(p.x + 2.2 + Float(i) * 0.4, 0, p.z - 1.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htLampBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.lanternPostBase()
        b.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htLampShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLampShadow"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.lanternPostShadow()
        s.position = SCNVector3(p.x + 2.5, 0.01, p.z - 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishLanternPostMaterials(on root: SCNNode) {
        let prefixes = ["htLamp"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.7 }
                mat.metalness.contents = 0.2
            }
        }
    }
}
