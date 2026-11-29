import SceneKit
import UIKit

/// Soft HT SoftLifeRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLifeRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmxBlooms(on: root)
        addGmxStems(on: root)
        addGmxLeaves(on: root)
        addGmxBees(on: root)
        addGmxDew(on: root)
        addGmxGrass(on: root)
        addGmxButterfly(on: root)
        addGmxStone(on: root)
        addGmxSoil(on: root)
        addGmxCloth(on: root)
        addGmxBase(on: root)
        addGmxShadow(on: root)
        polishSoftLifeRingMossCrestMaterials(on: root)
    }

    private static func addGmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLifeRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmxStems(on root: SCNNode) {
        if root.childNode(withName: "htGmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLifeRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLifeRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmxBees(on root: SCNNode) {
        if root.childNode(withName: "htGmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLifeRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmxDew(on root: SCNNode) {
        if root.childNode(withName: "htGmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLifeRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLifeRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLifeRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmxStone(on root: SCNNode) {
        if root.childNode(withName: "htGmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLifeRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLifeRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLifeRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmxBase(on root: SCNNode) {
        if root.childNode(withName: "htGmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLifeRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmxShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLifeRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLifeRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
