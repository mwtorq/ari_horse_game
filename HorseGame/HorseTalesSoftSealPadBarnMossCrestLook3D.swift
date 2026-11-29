import SceneKit
import UIKit

/// Soft HT SoftSealPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKRBlooms(on: root)
        addJKRStems(on: root)
        addJKRLeaves(on: root)
        addJKRBees(on: root)
        addJKRDew(on: root)
        addJKRGrass(on: root)
        addJKRButterfly(on: root)
        addJKRStone(on: root)
        addJKRSoil(on: root)
        addJKRCloth(on: root)
        addJKRBase(on: root)
        addJKRShadow(on: root)
        polishSoftSealPadBarnMossCrestMaterials(on: root)
    }

    private static func addJKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKRStems(on root: SCNNode) {
        if root.childNode(withName: "htJKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKRBees(on root: SCNNode) {
        if root.childNode(withName: "htJKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKRDew(on root: SCNNode) {
        if root.childNode(withName: "htJKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKRStone(on root: SCNNode) {
        if root.childNode(withName: "htJKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKRBase(on root: SCNNode) {
        if root.childNode(withName: "htJKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
