import SceneKit
import UIKit

/// Soft HT SoftChuckKeyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChuckKeyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEHBlooms(on: root)
        addDEHStems(on: root)
        addDEHLeaves(on: root)
        addDEHBees(on: root)
        addDEHDew(on: root)
        addDEHGrass(on: root)
        addDEHButterfly(on: root)
        addDEHStone(on: root)
        addDEHSoil(on: root)
        addDEHCloth(on: root)
        addDEHBase(on: root)
        addDEHShadow(on: root)
        polishSoftChuckKeyMossCrestMaterials(on: root)
    }

    private static func addDEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChuckKeyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEHStems(on root: SCNNode) {
        if root.childNode(withName: "htDEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChuckKeyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChuckKeyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEHBees(on root: SCNNode) {
        if root.childNode(withName: "htDEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChuckKeyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEHDew(on root: SCNNode) {
        if root.childNode(withName: "htDEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChuckKeyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChuckKeyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChuckKeyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEHStone(on root: SCNNode) {
        if root.childNode(withName: "htDEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChuckKeyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChuckKeyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChuckKeyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEHBase(on root: SCNNode) {
        if root.childNode(withName: "htDEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChuckKeyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChuckKeyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChuckKeyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
