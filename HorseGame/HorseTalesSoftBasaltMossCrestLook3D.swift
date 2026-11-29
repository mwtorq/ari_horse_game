import SceneKit
import UIKit

/// Soft HT SoftBasaltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasaltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZouBlooms(on: root)
        addZouStems(on: root)
        addZouLeaves(on: root)
        addZouBees(on: root)
        addZouDew(on: root)
        addZouGrass(on: root)
        addZouButterfly(on: root)
        addZouStone(on: root)
        addZouSoil(on: root)
        addZouCloth(on: root)
        addZouBase(on: root)
        addZouShadow(on: root)
        polishSoftBasaltMossCrestMaterials(on: root)
    }

    private static func addZouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasaltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZouStems(on root: SCNNode) {
        if root.childNode(withName: "htZouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasaltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasaltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZouBees(on root: SCNNode) {
        if root.childNode(withName: "htZouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasaltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZouDew(on root: SCNNode) {
        if root.childNode(withName: "htZouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasaltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZouGrass(on root: SCNNode) {
        if root.childNode(withName: "htZouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasaltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasaltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZouStone(on root: SCNNode) {
        if root.childNode(withName: "htZouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasaltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZouSoil(on root: SCNNode) {
        if root.childNode(withName: "htZouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasaltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZouCloth(on root: SCNNode) {
        if root.childNode(withName: "htZouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasaltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZouBase(on root: SCNNode) {
        if root.childNode(withName: "htZouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasaltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZouShadow(on root: SCNNode) {
        if root.childNode(withName: "htZouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZouShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasaltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasaltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
