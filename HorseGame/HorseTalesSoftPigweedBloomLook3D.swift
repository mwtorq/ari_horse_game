import SceneKit
import UIKit

/// Soft HT SoftPigweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPgbBlooms(on: root)
        addPgbStems(on: root)
        addPgbLeaves(on: root)
        addPgbBees(on: root)
        addPgbDew(on: root)
        addPgbGrass(on: root)
        addPgbButterfly(on: root)
        addPgbStone(on: root)
        addPgbSoil(on: root)
        addPgbCloth(on: root)
        addPgbBase(on: root)
        addPgbShadow(on: root)
        polishSoftPigweedBloomMaterials(on: root)
    }

    private static func addPgbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPgbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgbStems(on root: SCNNode) {
        if root.childNode(withName: "htPgbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPgbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPgbBees(on root: SCNNode) {
        if root.childNode(withName: "htPgbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgbDew(on root: SCNNode) {
        if root.childNode(withName: "htPgbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPgbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPgbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPgbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPgbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgbStone(on root: SCNNode) {
        if root.childNode(withName: "htPgbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPgbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPgbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgbBase(on root: SCNNode) {
        if root.childNode(withName: "htPgbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPgbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
