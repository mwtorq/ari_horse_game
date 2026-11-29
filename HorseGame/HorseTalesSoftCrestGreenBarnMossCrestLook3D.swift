import SceneKit
import UIKit

/// Soft HT SoftCrestGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUZBlooms(on: root)
        addJUZStems(on: root)
        addJUZLeaves(on: root)
        addJUZBees(on: root)
        addJUZDew(on: root)
        addJUZGrass(on: root)
        addJUZButterfly(on: root)
        addJUZStone(on: root)
        addJUZSoil(on: root)
        addJUZCloth(on: root)
        addJUZBase(on: root)
        addJUZShadow(on: root)
        polishSoftCrestGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUZStems(on root: SCNNode) {
        if root.childNode(withName: "htJUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUZBees(on root: SCNNode) {
        if root.childNode(withName: "htJUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUZDew(on root: SCNNode) {
        if root.childNode(withName: "htJUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUZStone(on root: SCNNode) {
        if root.childNode(withName: "htJUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUZBase(on root: SCNNode) {
        if root.childNode(withName: "htJUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
