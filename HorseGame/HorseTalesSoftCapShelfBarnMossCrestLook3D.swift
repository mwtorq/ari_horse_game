import SceneKit
import UIKit

/// Soft HT SoftCapShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWPBlooms(on: root)
        addJWPStems(on: root)
        addJWPLeaves(on: root)
        addJWPBees(on: root)
        addJWPDew(on: root)
        addJWPGrass(on: root)
        addJWPButterfly(on: root)
        addJWPStone(on: root)
        addJWPSoil(on: root)
        addJWPCloth(on: root)
        addJWPBase(on: root)
        addJWPShadow(on: root)
        polishSoftCapShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWPStems(on root: SCNNode) {
        if root.childNode(withName: "htJWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWPBees(on root: SCNNode) {
        if root.childNode(withName: "htJWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWPDew(on root: SCNNode) {
        if root.childNode(withName: "htJWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWPStone(on root: SCNNode) {
        if root.childNode(withName: "htJWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWPBase(on root: SCNNode) {
        if root.childNode(withName: "htJWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
