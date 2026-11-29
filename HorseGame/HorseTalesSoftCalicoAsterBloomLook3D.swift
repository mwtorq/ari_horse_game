import SceneKit
import UIKit

/// Soft HT SoftCalicoAsterBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalicoAsterBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCaxBlooms(on: root)
        addCaxStems(on: root)
        addCaxLeaves(on: root)
        addCaxBees(on: root)
        addCaxDew(on: root)
        addCaxGrass(on: root)
        addCaxButterfly(on: root)
        addCaxStone(on: root)
        addCaxSoil(on: root)
        addCaxCloth(on: root)
        addCaxBase(on: root)
        addCaxShadow(on: root)
        polishSoftCalicoAsterBloomMaterials(on: root)
    }

    private static func addCaxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCaxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalicoAsterBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaxStems(on root: SCNNode) {
        if root.childNode(withName: "htCaxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalicoAsterBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCaxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalicoAsterBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCaxBees(on root: SCNNode) {
        if root.childNode(withName: "htCaxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalicoAsterBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaxDew(on root: SCNNode) {
        if root.childNode(withName: "htCaxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalicoAsterBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCaxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCaxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalicoAsterBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCaxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCaxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalicoAsterBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaxStone(on root: SCNNode) {
        if root.childNode(withName: "htCaxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalicoAsterBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCaxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCaxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaxBase(on root: SCNNode) {
        if root.childNode(withName: "htCaxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCaxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalicoAsterBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
