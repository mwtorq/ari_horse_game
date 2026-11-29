import SceneKit
import UIKit

/// Soft HT SoftFrostAsterBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostAsterBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addFabBlooms(on: root)
        addFabStems(on: root)
        addFabLeaves(on: root)
        addFabBees(on: root)
        addFabDew(on: root)
        addFabGrass(on: root)
        addFabButterfly(on: root)
        addFabStone(on: root)
        addFabSoil(on: root)
        addFabCloth(on: root)
        addFabBase(on: root)
        addFabShadow(on: root)
        polishSoftFrostAsterBloomMaterials(on: root)
    }

    private static func addFabBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFabBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostAsterBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFabStems(on root: SCNNode) {
        if root.childNode(withName: "htFabStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostAsterBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFabLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFabLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostAsterBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFabBees(on root: SCNNode) {
        if root.childNode(withName: "htFabBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostAsterBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFabDew(on root: SCNNode) {
        if root.childNode(withName: "htFabDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostAsterBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFabGrass(on root: SCNNode) {
        if root.childNode(withName: "htFabGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostAsterBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFabButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFabButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostAsterBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFabStone(on root: SCNNode) {
        if root.childNode(withName: "htFabStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostAsterBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFabSoil(on root: SCNNode) {
        if root.childNode(withName: "htFabSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFabCloth(on root: SCNNode) {
        if root.childNode(withName: "htFabCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFabBase(on root: SCNNode) {
        if root.childNode(withName: "htFabBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFabShadow(on root: SCNNode) {
        if root.childNode(withName: "htFabShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFabShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFrostAsterBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostAsterBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
