import SceneKit
import UIKit

/// Soft HT SoftNewEnglandAsterBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewEnglandAsterBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addNebBlooms(on: root)
        addNebStems(on: root)
        addNebLeaves(on: root)
        addNebBees(on: root)
        addNebDew(on: root)
        addNebGrass(on: root)
        addNebButterfly(on: root)
        addNebStone(on: root)
        addNebSoil(on: root)
        addNebCloth(on: root)
        addNebBase(on: root)
        addNebShadow(on: root)
        polishSoftNewEnglandAsterBloomMaterials(on: root)
    }

    private static func addNebBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNebBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewEnglandAsterBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNebStems(on root: SCNNode) {
        if root.childNode(withName: "htNebStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewEnglandAsterBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNebLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNebLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewEnglandAsterBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNebBees(on root: SCNNode) {
        if root.childNode(withName: "htNebBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewEnglandAsterBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNebDew(on root: SCNNode) {
        if root.childNode(withName: "htNebDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewEnglandAsterBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNebGrass(on root: SCNNode) {
        if root.childNode(withName: "htNebGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewEnglandAsterBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNebButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNebButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewEnglandAsterBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNebStone(on root: SCNNode) {
        if root.childNode(withName: "htNebStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewEnglandAsterBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNebSoil(on root: SCNNode) {
        if root.childNode(withName: "htNebSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNebCloth(on root: SCNNode) {
        if root.childNode(withName: "htNebCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNebBase(on root: SCNNode) {
        if root.childNode(withName: "htNebBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNebShadow(on root: SCNNode) {
        if root.childNode(withName: "htNebShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNebShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewEnglandAsterBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewEnglandAsterBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
