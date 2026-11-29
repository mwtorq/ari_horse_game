import SceneKit
import UIKit

/// Soft HT SoftFoalSlipHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalSlipHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCVBlooms(on: root)
        addGCVStems(on: root)
        addGCVLeaves(on: root)
        addGCVBees(on: root)
        addGCVDew(on: root)
        addGCVGrass(on: root)
        addGCVButterfly(on: root)
        addGCVStone(on: root)
        addGCVSoil(on: root)
        addGCVCloth(on: root)
        addGCVBase(on: root)
        addGCVShadow(on: root)
        polishSoftFoalSlipHalterMossCrestMaterials(on: root)
    }

    private static func addGCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalSlipHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCVStems(on root: SCNNode) {
        if root.childNode(withName: "htGCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalSlipHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalSlipHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCVBees(on root: SCNNode) {
        if root.childNode(withName: "htGCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalSlipHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCVDew(on root: SCNNode) {
        if root.childNode(withName: "htGCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalSlipHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalSlipHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalSlipHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCVStone(on root: SCNNode) {
        if root.childNode(withName: "htGCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalSlipHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalSlipHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalSlipHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCVBase(on root: SCNNode) {
        if root.childNode(withName: "htGCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalSlipHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalSlipHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalSlipHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
