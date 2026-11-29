import SceneKit
import UIKit

/// Soft HT SoftCryptobioticMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCryptobioticMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNieBlooms(on: root)
        addNieStems(on: root)
        addNieLeaves(on: root)
        addNieBees(on: root)
        addNieDew(on: root)
        addNieGrass(on: root)
        addNieButterfly(on: root)
        addNieStone(on: root)
        addNieSoil(on: root)
        addNieCloth(on: root)
        addNieBase(on: root)
        addNieShadow(on: root)
        polishSoftCryptobioticMossCrestMaterials(on: root)
    }

    private static func addNieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCryptobioticMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNieStems(on root: SCNNode) {
        if root.childNode(withName: "htNieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCryptobioticMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCryptobioticMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNieBees(on root: SCNNode) {
        if root.childNode(withName: "htNieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCryptobioticMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNieDew(on root: SCNNode) {
        if root.childNode(withName: "htNieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCryptobioticMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNieGrass(on root: SCNNode) {
        if root.childNode(withName: "htNieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCryptobioticMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCryptobioticMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNieStone(on root: SCNNode) {
        if root.childNode(withName: "htNieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCryptobioticMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNieSoil(on root: SCNNode) {
        if root.childNode(withName: "htNieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryptobioticMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNieCloth(on root: SCNNode) {
        if root.childNode(withName: "htNieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryptobioticMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNieBase(on root: SCNNode) {
        if root.childNode(withName: "htNieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryptobioticMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNieShadow(on root: SCNNode) {
        if root.childNode(withName: "htNieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNieShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCryptobioticMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCryptobioticMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
