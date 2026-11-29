import SceneKit
import UIKit

/// Soft HT SoftLaurelHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEHBlooms(on: root)
        addJEHStems(on: root)
        addJEHLeaves(on: root)
        addJEHBees(on: root)
        addJEHDew(on: root)
        addJEHGrass(on: root)
        addJEHButterfly(on: root)
        addJEHStone(on: root)
        addJEHSoil(on: root)
        addJEHCloth(on: root)
        addJEHBase(on: root)
        addJEHShadow(on: root)
        polishSoftLaurelHangerMossCrestMaterials(on: root)
    }

    private static func addJEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEHStems(on root: SCNNode) {
        if root.childNode(withName: "htJEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEHBees(on root: SCNNode) {
        if root.childNode(withName: "htJEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEHDew(on root: SCNNode) {
        if root.childNode(withName: "htJEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEHStone(on root: SCNNode) {
        if root.childNode(withName: "htJEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEHBase(on root: SCNNode) {
        if root.childNode(withName: "htJEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
