import SceneKit
import UIKit

/// Soft HT SoftSmoothAsterBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmoothAsterBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSabBlooms(on: root)
        addSabStems(on: root)
        addSabLeaves(on: root)
        addSabBees(on: root)
        addSabDew(on: root)
        addSabGrass(on: root)
        addSabButterfly(on: root)
        addSabStone(on: root)
        addSabSoil(on: root)
        addSabCloth(on: root)
        addSabBase(on: root)
        addSabShadow(on: root)
        polishSoftSmoothAsterBloomMaterials(on: root)
    }

    private static func addSabBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSabBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmoothAsterBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSabStems(on root: SCNNode) {
        if root.childNode(withName: "htSabStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmoothAsterBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSabLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSabLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmoothAsterBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSabBees(on root: SCNNode) {
        if root.childNode(withName: "htSabBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmoothAsterBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSabDew(on root: SCNNode) {
        if root.childNode(withName: "htSabDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmoothAsterBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSabGrass(on root: SCNNode) {
        if root.childNode(withName: "htSabGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmoothAsterBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSabButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSabButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmoothAsterBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSabStone(on root: SCNNode) {
        if root.childNode(withName: "htSabStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmoothAsterBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSabSoil(on root: SCNNode) {
        if root.childNode(withName: "htSabSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSabCloth(on root: SCNNode) {
        if root.childNode(withName: "htSabCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSabBase(on root: SCNNode) {
        if root.childNode(withName: "htSabBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSabShadow(on root: SCNNode) {
        if root.childNode(withName: "htSabShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSabShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSmoothAsterBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmoothAsterBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
