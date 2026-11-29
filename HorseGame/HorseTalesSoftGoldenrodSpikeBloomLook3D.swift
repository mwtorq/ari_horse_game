import SceneKit
import UIKit

/// Soft HT SoftGoldenrodSpikeBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldenrodSpikeBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addGxbBlooms(on: root)
        addGxbStems(on: root)
        addGxbLeaves(on: root)
        addGxbBees(on: root)
        addGxbDew(on: root)
        addGxbGrass(on: root)
        addGxbButterfly(on: root)
        addGxbStone(on: root)
        addGxbSoil(on: root)
        addGxbCloth(on: root)
        addGxbBase(on: root)
        addGxbShadow(on: root)
        polishSoftGoldenrodSpikeBloomMaterials(on: root)
    }

    private static func addGxbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGxbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldenrodSpikeBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGxbStems(on root: SCNNode) {
        if root.childNode(withName: "htGxbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldenrodSpikeBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGxbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGxbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldenrodSpikeBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGxbBees(on root: SCNNode) {
        if root.childNode(withName: "htGxbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldenrodSpikeBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGxbDew(on root: SCNNode) {
        if root.childNode(withName: "htGxbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldenrodSpikeBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGxbGrass(on root: SCNNode) {
        if root.childNode(withName: "htGxbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldenrodSpikeBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGxbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGxbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldenrodSpikeBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGxbStone(on root: SCNNode) {
        if root.childNode(withName: "htGxbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldenrodSpikeBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGxbSoil(on root: SCNNode) {
        if root.childNode(withName: "htGxbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGxbCloth(on root: SCNNode) {
        if root.childNode(withName: "htGxbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGxbBase(on root: SCNNode) {
        if root.childNode(withName: "htGxbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGxbShadow(on root: SCNNode) {
        if root.childNode(withName: "htGxbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldenrodSpikeBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
