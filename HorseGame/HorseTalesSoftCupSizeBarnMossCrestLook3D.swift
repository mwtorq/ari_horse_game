import SceneKit
import UIKit

/// Soft HT SoftCupSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCVBlooms(on: root)
        addJCVStems(on: root)
        addJCVLeaves(on: root)
        addJCVBees(on: root)
        addJCVDew(on: root)
        addJCVGrass(on: root)
        addJCVButterfly(on: root)
        addJCVStone(on: root)
        addJCVSoil(on: root)
        addJCVCloth(on: root)
        addJCVBase(on: root)
        addJCVShadow(on: root)
        polishSoftCupSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCVStems(on root: SCNNode) {
        if root.childNode(withName: "htJCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCVBees(on root: SCNNode) {
        if root.childNode(withName: "htJCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCVDew(on root: SCNNode) {
        if root.childNode(withName: "htJCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCVStone(on root: SCNNode) {
        if root.childNode(withName: "htJCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCVBase(on root: SCNNode) {
        if root.childNode(withName: "htJCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
