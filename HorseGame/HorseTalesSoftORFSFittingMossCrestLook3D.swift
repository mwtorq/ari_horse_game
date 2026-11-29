import SceneKit
import UIKit

/// Soft HT SoftORFSFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftORFSFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSCBlooms(on: root)
        addCSCStems(on: root)
        addCSCLeaves(on: root)
        addCSCBees(on: root)
        addCSCDew(on: root)
        addCSCGrass(on: root)
        addCSCButterfly(on: root)
        addCSCStone(on: root)
        addCSCSoil(on: root)
        addCSCCloth(on: root)
        addCSCBase(on: root)
        addCSCShadow(on: root)
        polishSoftORFSFittingMossCrestMaterials(on: root)
    }

    private static func addCSCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softORFSFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSCStems(on root: SCNNode) {
        if root.childNode(withName: "htCSCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softORFSFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softORFSFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSCBees(on root: SCNNode) {
        if root.childNode(withName: "htCSCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softORFSFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSCDew(on root: SCNNode) {
        if root.childNode(withName: "htCSCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softORFSFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softORFSFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softORFSFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSCStone(on root: SCNNode) {
        if root.childNode(withName: "htCSCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softORFSFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softORFSFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softORFSFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSCBase(on root: SCNNode) {
        if root.childNode(withName: "htCSCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softORFSFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softORFSFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftORFSFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
