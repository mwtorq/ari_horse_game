import SceneKit
import UIKit

/// Soft HT SoftBreastplateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreastplateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPdwBlooms(on: root)
        addPdwStems(on: root)
        addPdwLeaves(on: root)
        addPdwBees(on: root)
        addPdwDew(on: root)
        addPdwGrass(on: root)
        addPdwButterfly(on: root)
        addPdwStone(on: root)
        addPdwSoil(on: root)
        addPdwCloth(on: root)
        addPdwBase(on: root)
        addPdwShadow(on: root)
        polishSoftBreastplateMossCrestMaterials(on: root)
    }

    private static func addPdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreastplateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdwStems(on root: SCNNode) {
        if root.childNode(withName: "htPdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreastplateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreastplateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPdwBees(on root: SCNNode) {
        if root.childNode(withName: "htPdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreastplateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdwDew(on root: SCNNode) {
        if root.childNode(withName: "htPdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreastplateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreastplateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreastplateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdwStone(on root: SCNNode) {
        if root.childNode(withName: "htPdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreastplateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreastplateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreastplateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdwBase(on root: SCNNode) {
        if root.childNode(withName: "htPdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreastplateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreastplateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreastplateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
