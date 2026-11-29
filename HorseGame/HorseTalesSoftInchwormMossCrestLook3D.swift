import SceneKit
import UIKit

/// Soft HT SoftInchwormMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInchwormMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMvmBlooms(on: root)
        addMvmStems(on: root)
        addMvmLeaves(on: root)
        addMvmBees(on: root)
        addMvmDew(on: root)
        addMvmGrass(on: root)
        addMvmButterfly(on: root)
        addMvmStone(on: root)
        addMvmSoil(on: root)
        addMvmCloth(on: root)
        addMvmBase(on: root)
        addMvmShadow(on: root)
        polishSoftInchwormMossCrestMaterials(on: root)
    }

    private static func addMvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softInchwormMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMvmStems(on root: SCNNode) {
        if root.childNode(withName: "htMvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softInchwormMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softInchwormMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMvmBees(on root: SCNNode) {
        if root.childNode(withName: "htMvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softInchwormMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMvmDew(on root: SCNNode) {
        if root.childNode(withName: "htMvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softInchwormMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htMvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softInchwormMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softInchwormMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMvmStone(on root: SCNNode) {
        if root.childNode(withName: "htMvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softInchwormMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htMvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInchwormMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htMvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInchwormMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMvmBase(on root: SCNNode) {
        if root.childNode(withName: "htMvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInchwormMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htMvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMvmShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInchwormMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInchwormMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
