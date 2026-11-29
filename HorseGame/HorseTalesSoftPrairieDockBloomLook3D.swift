import SceneKit
import UIKit

/// Soft HT SoftPrairieDockBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieDockBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPdbBlooms(on: root)
        addPdbStems(on: root)
        addPdbLeaves(on: root)
        addPdbBees(on: root)
        addPdbDew(on: root)
        addPdbGrass(on: root)
        addPdbButterfly(on: root)
        addPdbStone(on: root)
        addPdbSoil(on: root)
        addPdbCloth(on: root)
        addPdbBase(on: root)
        addPdbShadow(on: root)
        polishSoftPrairieDockBloomMaterials(on: root)
    }

    private static func addPdbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPdbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieDockBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdbStems(on root: SCNNode) {
        if root.childNode(withName: "htPdbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieDockBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPdbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieDockBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPdbBees(on root: SCNNode) {
        if root.childNode(withName: "htPdbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieDockBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdbDew(on root: SCNNode) {
        if root.childNode(withName: "htPdbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieDockBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPdbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPdbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieDockBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPdbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPdbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieDockBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdbStone(on root: SCNNode) {
        if root.childNode(withName: "htPdbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieDockBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPdbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPdbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdbBase(on root: SCNNode) {
        if root.childNode(withName: "htPdbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPdbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieDockBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
