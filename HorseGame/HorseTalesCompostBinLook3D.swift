import SceneKit
import UIKit

/// Soft HT compost bin accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCompostBinLook3D {

    static func applyAll(on root: SCNNode) {
        addBin(on: root)
        addLid(on: root)
        addHeap(on: root)
        addSlats(on: root)
        addPitchfork(on: root)
        addBucket(on: root)
        addLeaves(on: root)
        addWorms(on: root)
        addVent(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishCompostBinMaterials(on: root)
    }

    private static func addBin(on root: SCNNode) {
        if root.childNode(withName: "htCompBin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompBin"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.compostBinBody()
        b.position = SCNVector3(p.x + 2.8, 0, p.z + 2.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htCompLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompLid"
        let p = WorldCoords3D.place(.gardenPlots)
        let l = GeometryKit3D.compostBinLid()
        l.position = SCNVector3(p.x + 2.8, 0.85, p.z + 2.0)
        l.eulerAngles.x = -0.25
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addHeap(on root: SCNNode) {
        if root.childNode(withName: "htCompHeap", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompHeap"
        let p = WorldCoords3D.place(.gardenPlots)
        let h = GeometryKit3D.compostBinHeap()
        h.position = SCNVector3(p.x + 2.8, 0.4, p.z + 2.0)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addSlats(on root: SCNNode) {
        if root.childNode(withName: "htCompSlats", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompSlats"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let s = GeometryKit3D.compostBinSlat(index: i)
            s.position = SCNVector3(p.x + 2.8, 0.15 + Float(i) * 0.18, p.z + 2.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPitchfork(on root: SCNNode) {
        if root.childNode(withName: "htCompFork", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompFork"
        let p = WorldCoords3D.place(.gardenPlots)
        let f = GeometryKit3D.compostBinFork()
        f.position = SCNVector3(p.x + 3.3, 0.05, p.z + 1.8)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htCompBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompBucket"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.compostBinBucket()
        b.position = SCNVector3(p.x + 2.3, 0, p.z + 1.7)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCompLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let l = GeometryKit3D.compostBinLeaf(index: i)
            l.position = SCNVector3(p.x + 2.4 + Float(i) * 0.2, 0.02, p.z + 2.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addWorms(on root: SCNNode) {
        if root.childNode(withName: "htCompWorms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompWorms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let w = GeometryKit3D.compostBinWorm(index: i)
            w.position = SCNVector3(p.x + 2.6 + Float(i) * 0.2, 0.45, p.z + 2.05)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addVent(on root: SCNNode) {
        if root.childNode(withName: "htCompVent", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompVent"
        let p = WorldCoords3D.place(.gardenPlots)
        let v = GeometryKit3D.compostBinVent()
        v.position = SCNVector3(p.x + 2.8, 0.7, p.z + 1.7)
        group.addChildNode(v); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htCompPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompPath"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.compostBinPath(index: i)
            s.position = SCNVector3(p.x + 2.4 + Float(i) * 0.4, 0, p.z + 1.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htCompBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.compostBinBase()
        b.position = SCNVector3(p.x + 2.8, 0, p.z + 2.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htCompShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCompShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.compostBinShadow()
        s.position = SCNVector3(p.x + 2.8, 0.01, p.z + 2.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishCompostBinMaterials(on root: SCNNode) {
        let prefixes = ["htComp"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.93 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
