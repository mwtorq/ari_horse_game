import SceneKit
import UIKit

/// Soft HT SoftTrivetStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrivetStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVBBlooms(on: root)
        addDVBStems(on: root)
        addDVBLeaves(on: root)
        addDVBBees(on: root)
        addDVBDew(on: root)
        addDVBGrass(on: root)
        addDVBButterfly(on: root)
        addDVBStone(on: root)
        addDVBSoil(on: root)
        addDVBCloth(on: root)
        addDVBBase(on: root)
        addDVBShadow(on: root)
        polishSoftTrivetStandMossCrestMaterials(on: root)
    }

    private static func addDVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrivetStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVBStems(on root: SCNNode) {
        if root.childNode(withName: "htDVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrivetStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrivetStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVBBees(on root: SCNNode) {
        if root.childNode(withName: "htDVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrivetStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVBDew(on root: SCNNode) {
        if root.childNode(withName: "htDVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrivetStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrivetStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrivetStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVBStone(on root: SCNNode) {
        if root.childNode(withName: "htDVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrivetStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrivetStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrivetStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVBBase(on root: SCNNode) {
        if root.childNode(withName: "htDVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrivetStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrivetStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrivetStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
