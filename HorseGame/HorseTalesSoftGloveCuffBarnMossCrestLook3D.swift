import SceneKit
import UIKit

/// Soft HT SoftGloveCuffBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveCuffBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDXBlooms(on: root)
        addIDXStems(on: root)
        addIDXLeaves(on: root)
        addIDXBees(on: root)
        addIDXDew(on: root)
        addIDXGrass(on: root)
        addIDXButterfly(on: root)
        addIDXStone(on: root)
        addIDXSoil(on: root)
        addIDXCloth(on: root)
        addIDXBase(on: root)
        addIDXShadow(on: root)
        polishSoftGloveCuffBarnMossCrestMaterials(on: root)
    }

    private static func addIDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveCuffBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDXStems(on root: SCNNode) {
        if root.childNode(withName: "htIDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveCuffBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveCuffBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDXBees(on root: SCNNode) {
        if root.childNode(withName: "htIDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveCuffBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDXDew(on root: SCNNode) {
        if root.childNode(withName: "htIDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveCuffBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveCuffBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveCuffBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDXStone(on root: SCNNode) {
        if root.childNode(withName: "htIDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveCuffBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveCuffBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveCuffBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDXBase(on root: SCNNode) {
        if root.childNode(withName: "htIDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveCuffBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveCuffBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveCuffBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
