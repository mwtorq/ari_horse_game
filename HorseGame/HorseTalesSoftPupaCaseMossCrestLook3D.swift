import SceneKit
import UIKit

/// Soft HT SoftPupaCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPupaCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTvmBlooms(on: root)
        addTvmStems(on: root)
        addTvmLeaves(on: root)
        addTvmBees(on: root)
        addTvmDew(on: root)
        addTvmGrass(on: root)
        addTvmButterfly(on: root)
        addTvmStone(on: root)
        addTvmSoil(on: root)
        addTvmCloth(on: root)
        addTvmBase(on: root)
        addTvmShadow(on: root)
        polishSoftPupaCaseMossCrestMaterials(on: root)
    }

    private static func addTvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPupaCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTvmStems(on root: SCNNode) {
        if root.childNode(withName: "htTvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPupaCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPupaCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTvmBees(on root: SCNNode) {
        if root.childNode(withName: "htTvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPupaCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTvmDew(on root: SCNNode) {
        if root.childNode(withName: "htTvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPupaCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htTvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPupaCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPupaCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTvmStone(on root: SCNNode) {
        if root.childNode(withName: "htTvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPupaCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htTvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPupaCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htTvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPupaCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTvmBase(on root: SCNNode) {
        if root.childNode(withName: "htTvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPupaCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htTvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTvmShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPupaCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPupaCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
