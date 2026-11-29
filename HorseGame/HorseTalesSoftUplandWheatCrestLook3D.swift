import SceneKit
import UIKit

/// Soft HT SoftUplandWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUplandWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUwwBlooms(on: root)
        addUwwStems(on: root)
        addUwwLeaves(on: root)
        addUwwBees(on: root)
        addUwwDew(on: root)
        addUwwGrass(on: root)
        addUwwButterfly(on: root)
        addUwwStone(on: root)
        addUwwSoil(on: root)
        addUwwCloth(on: root)
        addUwwBase(on: root)
        addUwwShadow(on: root)
        polishSoftUplandWheatCrestMaterials(on: root)
    }

    private static func addUwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softUplandWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUwwStems(on root: SCNNode) {
        if root.childNode(withName: "htUwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softUplandWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softUplandWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUwwBees(on root: SCNNode) {
        if root.childNode(withName: "htUwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softUplandWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUwwDew(on root: SCNNode) {
        if root.childNode(withName: "htUwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softUplandWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softUplandWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softUplandWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUwwStone(on root: SCNNode) {
        if root.childNode(withName: "htUwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softUplandWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUplandWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUplandWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUwwBase(on root: SCNNode) {
        if root.childNode(withName: "htUwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUplandWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softUplandWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUplandWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
