import SceneKit
import UIKit

/// Soft HT SoftBootPullMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootPullMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFBBlooms(on: root)
        addBFBStems(on: root)
        addBFBLeaves(on: root)
        addBFBBees(on: root)
        addBFBDew(on: root)
        addBFBGrass(on: root)
        addBFBButterfly(on: root)
        addBFBStone(on: root)
        addBFBSoil(on: root)
        addBFBCloth(on: root)
        addBFBBase(on: root)
        addBFBShadow(on: root)
        polishSoftBootPullMossCrestMaterials(on: root)
    }

    private static func addBFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootPullMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFBStems(on root: SCNNode) {
        if root.childNode(withName: "htBFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootPullMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootPullMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFBBees(on root: SCNNode) {
        if root.childNode(withName: "htBFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootPullMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFBDew(on root: SCNNode) {
        if root.childNode(withName: "htBFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootPullMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootPullMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootPullMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFBStone(on root: SCNNode) {
        if root.childNode(withName: "htBFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootPullMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootPullMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootPullMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFBBase(on root: SCNNode) {
        if root.childNode(withName: "htBFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootPullMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootPullMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootPullMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
