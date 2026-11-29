import SceneKit
import UIKit

/// Soft HT SoftAsterBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsterBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addAsbBlooms(on: root)
        addAsbStems(on: root)
        addAsbLeaves(on: root)
        addAsbBees(on: root)
        addAsbDew(on: root)
        addAsbGrass(on: root)
        addAsbButterfly(on: root)
        addAsbStone(on: root)
        addAsbSoil(on: root)
        addAsbCloth(on: root)
        addAsbBase(on: root)
        addAsbShadow(on: root)
        polishSoftAsterBloomMaterials(on: root)
    }

    private static func addAsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsterBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsbStems(on root: SCNNode) {
        if root.childNode(withName: "htAsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsterBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsterBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsbBees(on root: SCNNode) {
        if root.childNode(withName: "htAsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsterBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsbDew(on root: SCNNode) {
        if root.childNode(withName: "htAsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsterBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsterBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsterBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsbStone(on root: SCNNode) {
        if root.childNode(withName: "htAsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsterBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsbBase(on root: SCNNode) {
        if root.childNode(withName: "htAsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAsterBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsterBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
