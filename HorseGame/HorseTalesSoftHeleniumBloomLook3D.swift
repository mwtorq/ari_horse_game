import SceneKit
import UIKit

/// Soft HT SoftHeleniumBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeleniumBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addHlbBlooms(on: root)
        addHlbStems(on: root)
        addHlbLeaves(on: root)
        addHlbBees(on: root)
        addHlbDew(on: root)
        addHlbGrass(on: root)
        addHlbButterfly(on: root)
        addHlbStone(on: root)
        addHlbSoil(on: root)
        addHlbCloth(on: root)
        addHlbBase(on: root)
        addHlbShadow(on: root)
        polishSoftHeleniumBloomMaterials(on: root)
    }

    private static func addHlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeleniumBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlbStems(on root: SCNNode) {
        if root.childNode(withName: "htHlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeleniumBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeleniumBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHlbBees(on root: SCNNode) {
        if root.childNode(withName: "htHlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeleniumBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlbDew(on root: SCNNode) {
        if root.childNode(withName: "htHlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeleniumBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htHlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeleniumBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeleniumBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlbStone(on root: SCNNode) {
        if root.childNode(withName: "htHlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeleniumBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htHlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htHlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlbBase(on root: SCNNode) {
        if root.childNode(withName: "htHlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htHlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeleniumBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
