import SceneKit
import UIKit

/// Soft HT SoftBindweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBindweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBdbBlooms(on: root)
        addBdbStems(on: root)
        addBdbLeaves(on: root)
        addBdbBees(on: root)
        addBdbDew(on: root)
        addBdbGrass(on: root)
        addBdbButterfly(on: root)
        addBdbStone(on: root)
        addBdbSoil(on: root)
        addBdbCloth(on: root)
        addBdbBase(on: root)
        addBdbShadow(on: root)
        polishSoftBindweedBloomMaterials(on: root)
    }

    private static func addBdbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBdbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBindweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdbStems(on root: SCNNode) {
        if root.childNode(withName: "htBdbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBindweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBdbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBdbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBindweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBdbBees(on root: SCNNode) {
        if root.childNode(withName: "htBdbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBindweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdbDew(on root: SCNNode) {
        if root.childNode(withName: "htBdbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBindweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBdbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBdbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBindweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBdbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBdbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBindweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdbStone(on root: SCNNode) {
        if root.childNode(withName: "htBdbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBindweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBdbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBdbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBdbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdbBase(on root: SCNNode) {
        if root.childNode(withName: "htBdbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBdbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBindweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
