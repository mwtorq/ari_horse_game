import SceneKit
import UIKit

/// Soft HT JoePyeSpire accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesJoePyeSpireLook3D {

    static func applyAll(on root: SCNNode) {
        addJpsBlooms(on: root)
        addJpsStems(on: root)
        addJpsLeaves(on: root)
        addJpsBees(on: root)
        addJpsDew(on: root)
        addJpsGrass(on: root)
        addJpsButterfly(on: root)
        addJpsStone(on: root)
        addJpsSoil(on: root)
        addJpsCloth(on: root)
        addJpsBase(on: root)
        addJpsShadow(on: root)
        polishJoePyeSpireMaterials(on: root)
    }

    private static func addJpsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJpsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.joePyeSpireBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.3, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpsStems(on root: SCNNode) {
        if root.childNode(withName: "htJpsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.joePyeSpireStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.15, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJpsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.joePyeSpireLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.33, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJpsBees(on root: SCNNode) {
        if root.childNode(withName: "htJpsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.joePyeSpireBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.4, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpsDew(on root: SCNNode) {
        if root.childNode(withName: "htJpsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.joePyeSpireDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.16, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJpsGrass(on root: SCNNode) {
        if root.childNode(withName: "htJpsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.joePyeSpireGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.32, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJpsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJpsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.joePyeSpireButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.46, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpsStone(on root: SCNNode) {
        if root.childNode(withName: "htJpsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.joePyeSpireStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpsSoil(on root: SCNNode) {
        if root.childNode(withName: "htJpsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.joePyeSpireSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addJpsCloth(on root: SCNNode) {
        if root.childNode(withName: "htJpsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.joePyeSpireCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addJpsBase(on root: SCNNode) {
        if root.childNode(withName: "htJpsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.joePyeSpireBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addJpsShadow(on root: SCNNode) {
        if root.childNode(withName: "htJpsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.joePyeSpireShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishJoePyeSpireMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
