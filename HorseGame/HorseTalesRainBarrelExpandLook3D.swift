import SceneKit
import UIKit

/// Soft HT rain barrel expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRainBarrelExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addBarrel(on: root)
        addSpigot(on: root)
        addDownspout(on: root)
        addLid(on: root)
        addStand(on: root)
        addWater(on: root)
        addMoss(on: root)
        addBucket(on: root)
        addScreen(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishRainBarrelExpandMaterials(on: root)
    }

    private static func addBarrel(on root: SCNNode) {
        if root.childNode(withName: "htRainBarrel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainBarrel"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.rainBarrelExpandBody()
        b.position = SCNVector3(p.x + 1.5, 0.2, p.z + 1.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addSpigot(on root: SCNNode) {
        if root.childNode(withName: "htRainSpigot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainSpigot"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.rainBarrelExpandSpigot()
        s.position = SCNVector3(p.x + 1.75, 0.45, p.z + 1.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addDownspout(on root: SCNNode) {
        if root.childNode(withName: "htRainSpout", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainSpout"
        let p = WorldCoords3D.place(.house)
        let d = GeometryKit3D.rainBarrelExpandDownspout()
        d.position = SCNVector3(p.x + 1.5, 1.2, p.z + 0.7)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htRainLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainLid"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.rainBarrelExpandLid()
        l.position = SCNVector3(p.x + 1.5, 0.95, p.z + 1.0)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htRainStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainStand"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.rainBarrelExpandStand()
        s.position = SCNVector3(p.x + 1.5, 0, p.z + 1.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addWater(on root: SCNNode) {
        if root.childNode(withName: "htRainWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainWater"
        let p = WorldCoords3D.place(.house)
        let w = GeometryKit3D.rainBarrelExpandWater()
        w.position = SCNVector3(p.x + 1.5, 0.7, p.z + 1.0)
        group.addChildNode(w); root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htRainMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainMoss"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let m = GeometryKit3D.rainBarrelExpandMoss(index: i)
            m.position = SCNVector3(p.x + 1.3 + Float(i) * 0.15, 0.25, p.z + 1.25)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htRainBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainBucket"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.rainBarrelExpandBucket()
        b.position = SCNVector3(p.x + 2.0, 0, p.z + 1.2)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addScreen(on root: SCNNode) {
        if root.childNode(withName: "htRainScreen", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainScreen"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.rainBarrelExpandScreen()
        s.position = SCNVector3(p.x + 1.5, 0.98, p.z + 1.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htRainPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainPath"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.rainBarrelExpandPath(index: i)
            s.position = SCNVector3(p.x + 1.2 + Float(i) * 0.4, 0, p.z + 1.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htRainBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.rainBarrelExpandBase()
        b.position = SCNVector3(p.x + 1.5, 0, p.z + 1.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htRainShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRainShadow"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.rainBarrelExpandShadow()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z + 1.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishRainBarrelExpandMaterials(on root: SCNNode) {
        let prefixes = ["htRain"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.8 }
                mat.metalness.contents = 0.08
            }
        }
    }
}
