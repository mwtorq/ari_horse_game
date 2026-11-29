import SceneKit
import UIKit

/// Soft HT SoftCrownDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGVBlooms(on: root)
        addJGVStems(on: root)
        addJGVLeaves(on: root)
        addJGVBees(on: root)
        addJGVDew(on: root)
        addJGVGrass(on: root)
        addJGVButterfly(on: root)
        addJGVStone(on: root)
        addJGVSoil(on: root)
        addJGVCloth(on: root)
        addJGVBase(on: root)
        addJGVShadow(on: root)
        polishSoftCrownDryBarnMossCrestMaterials(on: root)
    }

    private static func addJGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGVStems(on root: SCNNode) {
        if root.childNode(withName: "htJGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGVBees(on root: SCNNode) {
        if root.childNode(withName: "htJGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGVDew(on root: SCNNode) {
        if root.childNode(withName: "htJGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGVStone(on root: SCNNode) {
        if root.childNode(withName: "htJGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGVBase(on root: SCNNode) {
        if root.childNode(withName: "htJGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
