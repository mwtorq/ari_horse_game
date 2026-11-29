import SceneKit
import UIKit

/// Soft HT SoftSilesianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilesianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSBBlooms(on: root)
        addBSBStems(on: root)
        addBSBLeaves(on: root)
        addBSBBees(on: root)
        addBSBDew(on: root)
        addBSBGrass(on: root)
        addBSBButterfly(on: root)
        addBSBStone(on: root)
        addBSBSoil(on: root)
        addBSBCloth(on: root)
        addBSBBase(on: root)
        addBSBShadow(on: root)
        polishSoftSilesianTumblerMossCrestMaterials(on: root)
    }

    private static func addBSBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilesianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSBStems(on root: SCNNode) {
        if root.childNode(withName: "htBSBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilesianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilesianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSBBees(on root: SCNNode) {
        if root.childNode(withName: "htBSBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilesianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSBDew(on root: SCNNode) {
        if root.childNode(withName: "htBSBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilesianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilesianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilesianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSBStone(on root: SCNNode) {
        if root.childNode(withName: "htBSBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilesianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilesianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilesianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSBBase(on root: SCNNode) {
        if root.childNode(withName: "htBSBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilesianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilesianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilesianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
