import SceneKit
import UIKit

/// Soft HT bee skep accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeeSkepLook3D {

    static func applyAll(on root: SCNNode) {
        addDome(on: root)
        addBands(on: root)
        addStand(on: root)
        addEntrance(on: root)
        addFlowers(on: root)
        addBees(on: root)
        addLid(on: root)
        addFence(on: root)
        addPollen(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishBeeSkepMaterials(on: root)
    }

    private static func addDome(on root: SCNNode) {
        if root.childNode(withName: "htSkepDome", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepDome"
        let p = WorldCoords3D.place(.orchard)
        let d = GeometryKit3D.beeSkepDome()
        d.position = SCNVector3(p.x - 2.2, 0, p.z + 1.5)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addBands(on root: SCNNode) {
        if root.childNode(withName: "htSkepBands", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepBands"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let b = GeometryKit3D.beeSkepBand(index: i)
            b.position = SCNVector3(p.x - 2.2, 0.2 + Float(i) * 0.18, p.z + 1.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htSkepStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepStand"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.beeSkepStand()
        s.position = SCNVector3(p.x - 2.2, 0, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addEntrance(on root: SCNNode) {
        if root.childNode(withName: "htSkepEntrance", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepEntrance"
        let p = WorldCoords3D.place(.orchard)
        let e = GeometryKit3D.beeSkepEntrance()
        e.position = SCNVector3(p.x - 2.2, 0.15, p.z + 1.75)
        group.addChildNode(e)
        root.addChildNode(group)
    }

    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htSkepFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepFlowers"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let f = GeometryKit3D.beeSkepFlower(index: i)
            f.position = SCNVector3(p.x - 2.8 + Float(i) * 0.28, 0, p.z + 1.2)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addBees(on root: SCNNode) {
        if root.childNode(withName: "htSkepBees", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.beeSkepBee(index: i)
            b.position = SCNVector3(p.x - 2.0 + Float(i) * 0.15, 0.6 + Float(i) * 0.1, p.z + 1.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htSkepLid", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepLid"
        let p = WorldCoords3D.place(.orchard)
        let l = GeometryKit3D.beeSkepLid()
        l.position = SCNVector3(p.x - 2.2, 0.95, p.z + 1.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htSkepFence", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepFence"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let f = GeometryKit3D.beeSkepFence(index: i)
            f.position = SCNVector3(p.x - 3.0 + Float(i) * 0.5, 0, p.z + 2.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPollen(on root: SCNNode) {
        if root.childNode(withName: "htSkepPollen", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepPollen"
        let p = WorldCoords3D.place(.orchard)
        let pol = GeometryKit3D.beeSkepPollen()
        pol.position = SCNVector3(p.x - 1.8, 0.02, p.z + 1.4)
        group.addChildNode(pol)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htSkepPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepPath"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.beeSkepPath(index: i)
            s.position = SCNVector3(p.x - 2.5 + Float(i) * 0.4, 0, p.z + 0.9)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htSkepBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.beeSkepBase()
        b.position = SCNVector3(p.x - 2.2, 0, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkepShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSkepShadow"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.beeSkepShadow()
        s.position = SCNVector3(p.x - 2.2, 0.01, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishBeeSkepMaterials(on root: SCNNode) {
        let prefixes = ["htSkep"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.01
            }
        }
    }
}
