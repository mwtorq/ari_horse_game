import SceneKit
import UIKit

/// Soft HT SoftKumquatRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKumquatRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALWBlooms(on: root)
        addALWStems(on: root)
        addALWLeaves(on: root)
        addALWBees(on: root)
        addALWDew(on: root)
        addALWGrass(on: root)
        addALWButterfly(on: root)
        addALWStone(on: root)
        addALWSoil(on: root)
        addALWCloth(on: root)
        addALWBase(on: root)
        addALWShadow(on: root)
        polishSoftKumquatRowMossCrestMaterials(on: root)
    }

    private static func addALWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softKumquatRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALWStems(on root: SCNNode) {
        if root.childNode(withName: "htALWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softKumquatRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softKumquatRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALWBees(on root: SCNNode) {
        if root.childNode(withName: "htALWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softKumquatRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALWDew(on root: SCNNode) {
        if root.childNode(withName: "htALWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softKumquatRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALWGrass(on root: SCNNode) {
        if root.childNode(withName: "htALWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softKumquatRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softKumquatRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALWStone(on root: SCNNode) {
        if root.childNode(withName: "htALWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softKumquatRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALWSoil(on root: SCNNode) {
        if root.childNode(withName: "htALWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKumquatRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALWCloth(on root: SCNNode) {
        if root.childNode(withName: "htALWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKumquatRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALWBase(on root: SCNNode) {
        if root.childNode(withName: "htALWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKumquatRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALWShadow(on root: SCNNode) {
        if root.childNode(withName: "htALWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKumquatRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKumquatRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
