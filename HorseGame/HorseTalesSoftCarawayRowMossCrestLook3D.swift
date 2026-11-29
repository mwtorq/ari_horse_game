import SceneKit
import UIKit

/// Soft HT SoftCarawayRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarawayRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFWBlooms(on: root)
        addAFWStems(on: root)
        addAFWLeaves(on: root)
        addAFWBees(on: root)
        addAFWDew(on: root)
        addAFWGrass(on: root)
        addAFWButterfly(on: root)
        addAFWStone(on: root)
        addAFWSoil(on: root)
        addAFWCloth(on: root)
        addAFWBase(on: root)
        addAFWShadow(on: root)
        polishSoftCarawayRowMossCrestMaterials(on: root)
    }

    private static func addAFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarawayRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFWStems(on root: SCNNode) {
        if root.childNode(withName: "htAFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarawayRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarawayRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFWBees(on root: SCNNode) {
        if root.childNode(withName: "htAFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarawayRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFWDew(on root: SCNNode) {
        if root.childNode(withName: "htAFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarawayRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarawayRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarawayRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFWStone(on root: SCNNode) {
        if root.childNode(withName: "htAFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarawayRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarawayRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarawayRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFWBase(on root: SCNNode) {
        if root.childNode(withName: "htAFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarawayRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarawayRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarawayRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
