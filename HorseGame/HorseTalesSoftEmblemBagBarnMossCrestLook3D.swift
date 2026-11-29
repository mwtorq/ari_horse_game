import SceneKit
import UIKit

/// Soft HT SoftEmblemBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTVBlooms(on: root)
        addJTVStems(on: root)
        addJTVLeaves(on: root)
        addJTVBees(on: root)
        addJTVDew(on: root)
        addJTVGrass(on: root)
        addJTVButterfly(on: root)
        addJTVStone(on: root)
        addJTVSoil(on: root)
        addJTVCloth(on: root)
        addJTVBase(on: root)
        addJTVShadow(on: root)
        polishSoftEmblemBagBarnMossCrestMaterials(on: root)
    }

    private static func addJTVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTVStems(on root: SCNNode) {
        if root.childNode(withName: "htJTVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTVBees(on root: SCNNode) {
        if root.childNode(withName: "htJTVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTVDew(on root: SCNNode) {
        if root.childNode(withName: "htJTVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTVStone(on root: SCNNode) {
        if root.childNode(withName: "htJTVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTVBase(on root: SCNNode) {
        if root.childNode(withName: "htJTVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
