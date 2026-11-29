import SceneKit
import UIKit

/// Soft HT SoftInkClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLHBlooms(on: root)
        addJLHStems(on: root)
        addJLHLeaves(on: root)
        addJLHBees(on: root)
        addJLHDew(on: root)
        addJLHGrass(on: root)
        addJLHButterfly(on: root)
        addJLHStone(on: root)
        addJLHSoil(on: root)
        addJLHCloth(on: root)
        addJLHBase(on: root)
        addJLHShadow(on: root)
        polishSoftInkClothMossCrestMaterials(on: root)
    }

    private static func addJLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLHStems(on root: SCNNode) {
        if root.childNode(withName: "htJLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLHBees(on root: SCNNode) {
        if root.childNode(withName: "htJLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLHDew(on root: SCNNode) {
        if root.childNode(withName: "htJLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLHStone(on root: SCNNode) {
        if root.childNode(withName: "htJLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLHBase(on root: SCNNode) {
        if root.childNode(withName: "htJLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
