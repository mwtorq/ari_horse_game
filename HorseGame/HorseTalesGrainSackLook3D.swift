import SceneKit
import UIKit

/// Soft HT grain sack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGrainSackLook3D {

    static func applyAll(on root: SCNNode) {
        addSacks(on: root)
        addSpill(on: root)
        addScoop(on: root)
        addTwine(on: root)
        addPallet(on: root)
        addLabel(on: root)
        addMice(on: root)
        addScale(on: root)
        addBroom(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishGrainSackMaterials(on: root)
    }

    private static func addSacks(on root: SCNNode) {
        if root.childNode(withName: "htGrainSacks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainSacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let s = GeometryKit3D.grainSackBody(index: i)
            let row = i / 3; let col = i % 3
            s.position = SCNVector3(p.x + 1.0 + Float(col) * 0.4, Float(row) * 0.35, p.z + 2.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addSpill(on root: SCNNode) {
        if root.childNode(withName: "htGrainSpill", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainSpill"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.grainSackSpill()
        s.position = SCNVector3(p.x + 1.2, 0.02, p.z + 2.8)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addScoop(on root: SCNNode) {
        if root.childNode(withName: "htGrainScoop", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainScoop"
        let p = WorldCoords3D.place(.barn)
        let scoop = GeometryKit3D.grainSackScoop()
        scoop.position = SCNVector3(p.x + 1.8, 0.05, p.z + 2.7)
        group.addChildNode(scoop); root.addChildNode(group)
    }

    private static func addTwine(on root: SCNNode) {
        if root.childNode(withName: "htGrainTwine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainTwine"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.grainSackTwine()
        t.position = SCNVector3(p.x + 1.4, 0.4, p.z + 2.5)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addPallet(on root: SCNNode) {
        if root.childNode(withName: "htGrainPallet", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainPallet"
        let p = WorldCoords3D.place(.barn)
        let pal = GeometryKit3D.grainSackPallet()
        pal.position = SCNVector3(p.x + 1.4, 0, p.z + 2.5)
        group.addChildNode(pal); root.addChildNode(group)
    }

    private static func addLabel(on root: SCNNode) {
        if root.childNode(withName: "htGrainLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainLabel"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.grainSackLabel()
        l.position = SCNVector3(p.x + 1.0, 0.25, p.z + 2.7)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addMice(on root: SCNNode) {
        if root.childNode(withName: "htGrainMice", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainMice"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let m = GeometryKit3D.grainSackMouse(index: i)
            m.position = SCNVector3(p.x + 0.7 + Float(i) * 0.3, 0.04, p.z + 2.9)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addScale(on root: SCNNode) {
        if root.childNode(withName: "htGrainScale", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainScale"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.grainSackScale()
        s.position = SCNVector3(p.x + 2.0, 0, p.z + 2.4)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addBroom(on root: SCNNode) {
        if root.childNode(withName: "htGrainBroom", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainBroom"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.grainSackBroom()
        b.position = SCNVector3(p.x + 2.2, 0.05, p.z + 2.7)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htGrainPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainPath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.grainSackPath(index: i)
            s.position = SCNVector3(p.x + 0.8 + Float(i) * 0.4, 0, p.z + 3.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htGrainBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.grainSackBase()
        b.position = SCNVector3(p.x + 1.4, 0, p.z + 2.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrainShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrainShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.grainSackShadow()
        s.position = SCNVector3(p.x + 1.4, 0.01, p.z + 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishGrainSackMaterials(on root: SCNNode) {
        let prefixes = ["htGrain"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.92 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
