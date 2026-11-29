import SceneKit
import UIKit

/// Soft HT SoftMountainMintLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountainMintLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMmlBlooms(on: root)
        addMmlStems(on: root)
        addMmlLeaves(on: root)
        addMmlBees(on: root)
        addMmlDew(on: root)
        addMmlGrass(on: root)
        addMmlButterfly(on: root)
        addMmlStone(on: root)
        addMmlSoil(on: root)
        addMmlCloth(on: root)
        addMmlBase(on: root)
        addMmlShadow(on: root)
        polishSoftMountainMintLeafMaterials(on: root)
    }

    private static func addMmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountainMintLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmlStems(on root: SCNNode) {
        if root.childNode(withName: "htMmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountainMintLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountainMintLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmlBees(on root: SCNNode) {
        if root.childNode(withName: "htMmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountainMintLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmlDew(on root: SCNNode) {
        if root.childNode(withName: "htMmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountainMintLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountainMintLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountainMintLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmlStone(on root: SCNNode) {
        if root.childNode(withName: "htMmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountainMintLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmlBase(on root: SCNNode) {
        if root.childNode(withName: "htMmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountainMintLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
