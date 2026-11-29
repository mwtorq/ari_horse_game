import SceneKit
import UIKit

/// Soft HT SoftViburnumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViburnumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVlwBlooms(on: root)
        addVlwStems(on: root)
        addVlwLeaves(on: root)
        addVlwBees(on: root)
        addVlwDew(on: root)
        addVlwGrass(on: root)
        addVlwButterfly(on: root)
        addVlwStone(on: root)
        addVlwSoil(on: root)
        addVlwCloth(on: root)
        addVlwBase(on: root)
        addVlwShadow(on: root)
        polishSoftViburnumMossCrestMaterials(on: root)
    }

    private static func addVlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softViburnumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlwStems(on root: SCNNode) {
        if root.childNode(withName: "htVlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softViburnumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softViburnumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVlwBees(on root: SCNNode) {
        if root.childNode(withName: "htVlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softViburnumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlwDew(on root: SCNNode) {
        if root.childNode(withName: "htVlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softViburnumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softViburnumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softViburnumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlwStone(on root: SCNNode) {
        if root.childNode(withName: "htVlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softViburnumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViburnumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViburnumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlwBase(on root: SCNNode) {
        if root.childNode(withName: "htVlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViburnumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softViburnumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViburnumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
