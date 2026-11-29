import SceneKit
import UIKit

/// Soft HT SoftLaurelBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDVBlooms(on: root)
        addJDVStems(on: root)
        addJDVLeaves(on: root)
        addJDVBees(on: root)
        addJDVDew(on: root)
        addJDVGrass(on: root)
        addJDVButterfly(on: root)
        addJDVStone(on: root)
        addJDVSoil(on: root)
        addJDVCloth(on: root)
        addJDVBase(on: root)
        addJDVShadow(on: root)
        polishSoftLaurelBagBarnMossCrestMaterials(on: root)
    }

    private static func addJDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDVStems(on root: SCNNode) {
        if root.childNode(withName: "htJDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDVBees(on root: SCNNode) {
        if root.childNode(withName: "htJDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDVDew(on root: SCNNode) {
        if root.childNode(withName: "htJDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDVStone(on root: SCNNode) {
        if root.childNode(withName: "htJDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDVBase(on root: SCNNode) {
        if root.childNode(withName: "htJDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
