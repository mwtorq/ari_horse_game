import SceneKit
import UIKit

/// Soft HT SoftWhiteCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWkxBlooms(on: root)
        addWkxStems(on: root)
        addWkxLeaves(on: root)
        addWkxBees(on: root)
        addWkxDew(on: root)
        addWkxGrass(on: root)
        addWkxButterfly(on: root)
        addWkxStone(on: root)
        addWkxSoil(on: root)
        addWkxCloth(on: root)
        addWkxBase(on: root)
        addWkxShadow(on: root)
        polishSoftWhiteCloverMossCrestMaterials(on: root)
    }

    private static func addWkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkxStems(on root: SCNNode) {
        if root.childNode(withName: "htWkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWkxBees(on root: SCNNode) {
        if root.childNode(withName: "htWkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkxDew(on root: SCNNode) {
        if root.childNode(withName: "htWkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htWkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkxStone(on root: SCNNode) {
        if root.childNode(withName: "htWkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htWkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWhiteCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htWkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWhiteCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkxBase(on root: SCNNode) {
        if root.childNode(withName: "htWkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWhiteCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htWkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWhiteCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
