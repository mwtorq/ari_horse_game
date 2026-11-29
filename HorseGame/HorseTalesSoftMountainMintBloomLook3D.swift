import SceneKit
import UIKit

/// Soft HT SoftMountainMintBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountainMintBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMmbBlooms(on: root)
        addMmbStems(on: root)
        addMmbLeaves(on: root)
        addMmbBees(on: root)
        addMmbDew(on: root)
        addMmbGrass(on: root)
        addMmbButterfly(on: root)
        addMmbStone(on: root)
        addMmbSoil(on: root)
        addMmbCloth(on: root)
        addMmbBase(on: root)
        addMmbShadow(on: root)
        polishSoftMountainMintBloomMaterials(on: root)
    }

    private static func addMmbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountainMintBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmbStems(on root: SCNNode) {
        if root.childNode(withName: "htMmbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountainMintBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountainMintBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmbBees(on root: SCNNode) {
        if root.childNode(withName: "htMmbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountainMintBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmbDew(on root: SCNNode) {
        if root.childNode(withName: "htMmbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountainMintBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountainMintBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountainMintBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmbStone(on root: SCNNode) {
        if root.childNode(withName: "htMmbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountainMintBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmbBase(on root: SCNNode) {
        if root.childNode(withName: "htMmbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMountainMintBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountainMintBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
