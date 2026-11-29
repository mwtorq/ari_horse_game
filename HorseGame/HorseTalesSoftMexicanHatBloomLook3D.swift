import SceneKit
import UIKit

/// Soft HT SoftMexicanHatBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMexicanHatBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMhbBlooms(on: root)
        addMhbStems(on: root)
        addMhbLeaves(on: root)
        addMhbBees(on: root)
        addMhbDew(on: root)
        addMhbGrass(on: root)
        addMhbButterfly(on: root)
        addMhbStone(on: root)
        addMhbSoil(on: root)
        addMhbCloth(on: root)
        addMhbBase(on: root)
        addMhbShadow(on: root)
        polishSoftMexicanHatBloomMaterials(on: root)
    }

    private static func addMhbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMhbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMexicanHatBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhbStems(on root: SCNNode) {
        if root.childNode(withName: "htMhbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMexicanHatBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMhbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMexicanHatBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMhbBees(on root: SCNNode) {
        if root.childNode(withName: "htMhbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMexicanHatBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhbDew(on root: SCNNode) {
        if root.childNode(withName: "htMhbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMexicanHatBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMhbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMhbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMexicanHatBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMhbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMhbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMexicanHatBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhbStone(on root: SCNNode) {
        if root.childNode(withName: "htMhbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMexicanHatBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMhbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMhbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhbBase(on root: SCNNode) {
        if root.childNode(withName: "htMhbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMhbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMexicanHatBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
