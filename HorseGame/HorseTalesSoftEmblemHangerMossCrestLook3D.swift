import SceneKit
import UIKit

/// Soft HT SoftEmblemHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUHBlooms(on: root)
        addJUHStems(on: root)
        addJUHLeaves(on: root)
        addJUHBees(on: root)
        addJUHDew(on: root)
        addJUHGrass(on: root)
        addJUHButterfly(on: root)
        addJUHStone(on: root)
        addJUHSoil(on: root)
        addJUHCloth(on: root)
        addJUHBase(on: root)
        addJUHShadow(on: root)
        polishSoftEmblemHangerMossCrestMaterials(on: root)
    }

    private static func addJUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUHStems(on root: SCNNode) {
        if root.childNode(withName: "htJUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUHBees(on root: SCNNode) {
        if root.childNode(withName: "htJUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUHDew(on root: SCNNode) {
        if root.childNode(withName: "htJUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUHStone(on root: SCNNode) {
        if root.childNode(withName: "htJUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUHBase(on root: SCNNode) {
        if root.childNode(withName: "htJUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
