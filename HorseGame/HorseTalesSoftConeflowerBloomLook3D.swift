import SceneKit
import UIKit

/// Soft HT SoftConeflowerBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeflowerBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCnyBlooms(on: root)
        addCnyStems(on: root)
        addCnyLeaves(on: root)
        addCnyBees(on: root)
        addCnyDew(on: root)
        addCnyGrass(on: root)
        addCnyButterfly(on: root)
        addCnyStone(on: root)
        addCnySoil(on: root)
        addCnyCloth(on: root)
        addCnyBase(on: root)
        addCnyShadow(on: root)
        polishSoftConeflowerBloomMaterials(on: root)
    }

    private static func addCnyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeflowerBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnyStems(on root: SCNNode) {
        if root.childNode(withName: "htCnyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeflowerBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeflowerBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnyBees(on root: SCNNode) {
        if root.childNode(withName: "htCnyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeflowerBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnyDew(on root: SCNNode) {
        if root.childNode(withName: "htCnyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeflowerBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeflowerBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeflowerBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnyStone(on root: SCNNode) {
        if root.childNode(withName: "htCnyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeflowerBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnySoil(on root: SCNNode) {
        if root.childNode(withName: "htCnySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnyBase(on root: SCNNode) {
        if root.childNode(withName: "htCnyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeflowerBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeflowerBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
