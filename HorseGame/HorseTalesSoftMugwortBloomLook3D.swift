import SceneKit
import UIKit

/// Soft HT SoftMugwortBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMugwortBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMwbBlooms(on: root)
        addMwbStems(on: root)
        addMwbLeaves(on: root)
        addMwbBees(on: root)
        addMwbDew(on: root)
        addMwbGrass(on: root)
        addMwbButterfly(on: root)
        addMwbStone(on: root)
        addMwbSoil(on: root)
        addMwbCloth(on: root)
        addMwbBase(on: root)
        addMwbShadow(on: root)
        polishSoftMugwortBloomMaterials(on: root)
    }

    private static func addMwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMugwortBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwbStems(on root: SCNNode) {
        if root.childNode(withName: "htMwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMugwortBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMugwortBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwbBees(on root: SCNNode) {
        if root.childNode(withName: "htMwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMugwortBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwbDew(on root: SCNNode) {
        if root.childNode(withName: "htMwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMugwortBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMugwortBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMugwortBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwbStone(on root: SCNNode) {
        if root.childNode(withName: "htMwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMugwortBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwbBase(on root: SCNNode) {
        if root.childNode(withName: "htMwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMugwortBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
