import SceneKit
import UIKit

/// Soft HT SoftNacreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNacreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDyiBlooms(on: root)
        addDyiStems(on: root)
        addDyiLeaves(on: root)
        addDyiBees(on: root)
        addDyiDew(on: root)
        addDyiGrass(on: root)
        addDyiButterfly(on: root)
        addDyiStone(on: root)
        addDyiSoil(on: root)
        addDyiCloth(on: root)
        addDyiBase(on: root)
        addDyiShadow(on: root)
        polishSoftNacreMossCrestMaterials(on: root)
    }

    private static func addDyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNacreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyiStems(on root: SCNNode) {
        if root.childNode(withName: "htDyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNacreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNacreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDyiBees(on root: SCNNode) {
        if root.childNode(withName: "htDyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNacreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyiDew(on root: SCNNode) {
        if root.childNode(withName: "htDyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNacreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNacreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNacreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyiStone(on root: SCNNode) {
        if root.childNode(withName: "htDyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNacreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNacreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNacreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyiBase(on root: SCNNode) {
        if root.childNode(withName: "htDyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNacreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNacreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNacreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
