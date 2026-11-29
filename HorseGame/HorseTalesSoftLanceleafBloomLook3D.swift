import SceneKit
import UIKit

/// Soft HT SoftLanceleafBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLanceleafBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addLnbBlooms(on: root)
        addLnbStems(on: root)
        addLnbLeaves(on: root)
        addLnbBees(on: root)
        addLnbDew(on: root)
        addLnbGrass(on: root)
        addLnbButterfly(on: root)
        addLnbStone(on: root)
        addLnbSoil(on: root)
        addLnbCloth(on: root)
        addLnbBase(on: root)
        addLnbShadow(on: root)
        polishSoftLanceleafBloomMaterials(on: root)
    }

    private static func addLnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLanceleafBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnbStems(on root: SCNNode) {
        if root.childNode(withName: "htLnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLanceleafBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLanceleafBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLnbBees(on root: SCNNode) {
        if root.childNode(withName: "htLnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLanceleafBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnbDew(on root: SCNNode) {
        if root.childNode(withName: "htLnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLanceleafBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htLnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLanceleafBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLanceleafBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnbStone(on root: SCNNode) {
        if root.childNode(withName: "htLnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLanceleafBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htLnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htLnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnbBase(on root: SCNNode) {
        if root.childNode(withName: "htLnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htLnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLanceleafBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLanceleafBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
