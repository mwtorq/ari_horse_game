import SceneKit
import UIKit

/// Soft HT SoftDewDropMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDewDropMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHhuBlooms(on: root)
        addHhuStems(on: root)
        addHhuLeaves(on: root)
        addHhuBees(on: root)
        addHhuDew(on: root)
        addHhuGrass(on: root)
        addHhuButterfly(on: root)
        addHhuStone(on: root)
        addHhuSoil(on: root)
        addHhuCloth(on: root)
        addHhuBase(on: root)
        addHhuShadow(on: root)
        polishSoftDewDropMossCrestMaterials(on: root)
    }

    private static func addHhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDewDropMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhuStems(on root: SCNNode) {
        if root.childNode(withName: "htHhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDewDropMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDewDropMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHhuBees(on root: SCNNode) {
        if root.childNode(withName: "htHhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDewDropMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhuDew(on root: SCNNode) {
        if root.childNode(withName: "htHhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDewDropMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htHhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDewDropMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDewDropMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhuStone(on root: SCNNode) {
        if root.childNode(withName: "htHhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDewDropMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htHhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDewDropMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htHhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDewDropMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhuBase(on root: SCNNode) {
        if root.childNode(withName: "htHhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDewDropMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htHhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDewDropMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDewDropMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
