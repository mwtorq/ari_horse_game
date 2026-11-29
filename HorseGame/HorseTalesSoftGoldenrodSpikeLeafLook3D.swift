import SceneKit
import UIKit

/// Soft HT SoftGoldenrodSpikeLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldenrodSpikeLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addGskBlooms(on: root)
        addGskStems(on: root)
        addGskLeaves(on: root)
        addGskBees(on: root)
        addGskDew(on: root)
        addGskGrass(on: root)
        addGskButterfly(on: root)
        addGskStone(on: root)
        addGskSoil(on: root)
        addGskCloth(on: root)
        addGskBase(on: root)
        addGskShadow(on: root)
        polishSoftGoldenrodSpikeLeafMaterials(on: root)
    }

    private static func addGskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldenrodSpikeLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGskStems(on root: SCNNode) {
        if root.childNode(withName: "htGskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldenrodSpikeLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldenrodSpikeLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGskBees(on root: SCNNode) {
        if root.childNode(withName: "htGskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldenrodSpikeLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGskDew(on root: SCNNode) {
        if root.childNode(withName: "htGskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldenrodSpikeLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGskGrass(on root: SCNNode) {
        if root.childNode(withName: "htGskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldenrodSpikeLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldenrodSpikeLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGskStone(on root: SCNNode) {
        if root.childNode(withName: "htGskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldenrodSpikeLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGskSoil(on root: SCNNode) {
        if root.childNode(withName: "htGskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGskCloth(on root: SCNNode) {
        if root.childNode(withName: "htGskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGskBase(on root: SCNNode) {
        if root.childNode(withName: "htGskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGskShadow(on root: SCNNode) {
        if root.childNode(withName: "htGskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGskShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGoldenrodSpikeLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldenrodSpikeLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
