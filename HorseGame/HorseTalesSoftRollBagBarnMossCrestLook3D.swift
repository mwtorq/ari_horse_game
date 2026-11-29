import SceneKit
import UIKit

/// Soft HT SoftRollBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSPBlooms(on: root)
        addJSPStems(on: root)
        addJSPLeaves(on: root)
        addJSPBees(on: root)
        addJSPDew(on: root)
        addJSPGrass(on: root)
        addJSPButterfly(on: root)
        addJSPStone(on: root)
        addJSPSoil(on: root)
        addJSPCloth(on: root)
        addJSPBase(on: root)
        addJSPShadow(on: root)
        polishSoftRollBagBarnMossCrestMaterials(on: root)
    }

    private static func addJSPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSPStems(on root: SCNNode) {
        if root.childNode(withName: "htJSPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSPBees(on root: SCNNode) {
        if root.childNode(withName: "htJSPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSPDew(on root: SCNNode) {
        if root.childNode(withName: "htJSPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSPStone(on root: SCNNode) {
        if root.childNode(withName: "htJSPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSPBase(on root: SCNNode) {
        if root.childNode(withName: "htJSPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
