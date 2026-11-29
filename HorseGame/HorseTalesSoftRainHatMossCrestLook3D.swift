import SceneKit
import UIKit

/// Soft HT SoftRainHatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainHatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJieBlooms(on: root)
        addJieStems(on: root)
        addJieLeaves(on: root)
        addJieBees(on: root)
        addJieDew(on: root)
        addJieGrass(on: root)
        addJieButterfly(on: root)
        addJieStone(on: root)
        addJieSoil(on: root)
        addJieCloth(on: root)
        addJieBase(on: root)
        addJieShadow(on: root)
        polishSoftRainHatMossCrestMaterials(on: root)
    }

    private static func addJieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainHatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJieStems(on root: SCNNode) {
        if root.childNode(withName: "htJieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainHatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainHatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJieBees(on root: SCNNode) {
        if root.childNode(withName: "htJieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainHatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJieDew(on root: SCNNode) {
        if root.childNode(withName: "htJieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainHatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJieGrass(on root: SCNNode) {
        if root.childNode(withName: "htJieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainHatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainHatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJieStone(on root: SCNNode) {
        if root.childNode(withName: "htJieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainHatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJieSoil(on root: SCNNode) {
        if root.childNode(withName: "htJieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainHatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJieCloth(on root: SCNNode) {
        if root.childNode(withName: "htJieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainHatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJieBase(on root: SCNNode) {
        if root.childNode(withName: "htJieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainHatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJieShadow(on root: SCNNode) {
        if root.childNode(withName: "htJieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJieShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainHatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainHatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
