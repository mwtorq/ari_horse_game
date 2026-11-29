import SceneKit
import UIKit

/// Soft HT SoftSilkyAsterBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilkyAsterBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSybBlooms(on: root)
        addSybStems(on: root)
        addSybLeaves(on: root)
        addSybBees(on: root)
        addSybDew(on: root)
        addSybGrass(on: root)
        addSybButterfly(on: root)
        addSybStone(on: root)
        addSybSoil(on: root)
        addSybCloth(on: root)
        addSybBase(on: root)
        addSybShadow(on: root)
        polishSoftSilkyAsterBloomMaterials(on: root)
    }

    private static func addSybBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSybBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilkyAsterBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSybStems(on root: SCNNode) {
        if root.childNode(withName: "htSybStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilkyAsterBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSybLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSybLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilkyAsterBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSybBees(on root: SCNNode) {
        if root.childNode(withName: "htSybBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilkyAsterBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSybDew(on root: SCNNode) {
        if root.childNode(withName: "htSybDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilkyAsterBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSybGrass(on root: SCNNode) {
        if root.childNode(withName: "htSybGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilkyAsterBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSybButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSybButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilkyAsterBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSybStone(on root: SCNNode) {
        if root.childNode(withName: "htSybStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilkyAsterBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSybSoil(on root: SCNNode) {
        if root.childNode(withName: "htSybSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSybCloth(on root: SCNNode) {
        if root.childNode(withName: "htSybCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSybBase(on root: SCNNode) {
        if root.childNode(withName: "htSybBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSybShadow(on root: SCNNode) {
        if root.childNode(withName: "htSybShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSybShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilkyAsterBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilkyAsterBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
