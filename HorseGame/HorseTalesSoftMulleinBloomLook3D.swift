import SceneKit
import UIKit

/// Soft HT SoftMulleinBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulleinBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMlbBlooms(on: root)
        addMlbStems(on: root)
        addMlbLeaves(on: root)
        addMlbBees(on: root)
        addMlbDew(on: root)
        addMlbGrass(on: root)
        addMlbButterfly(on: root)
        addMlbStone(on: root)
        addMlbSoil(on: root)
        addMlbCloth(on: root)
        addMlbBase(on: root)
        addMlbShadow(on: root)
        polishSoftMulleinBloomMaterials(on: root)
    }

    private static func addMlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulleinBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlbStems(on root: SCNNode) {
        if root.childNode(withName: "htMlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulleinBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulleinBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMlbBees(on root: SCNNode) {
        if root.childNode(withName: "htMlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulleinBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlbDew(on root: SCNNode) {
        if root.childNode(withName: "htMlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulleinBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulleinBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulleinBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlbStone(on root: SCNNode) {
        if root.childNode(withName: "htMlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulleinBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlbBase(on root: SCNNode) {
        if root.childNode(withName: "htMlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMulleinBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulleinBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
