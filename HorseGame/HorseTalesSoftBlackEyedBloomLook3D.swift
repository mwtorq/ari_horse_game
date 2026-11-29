import SceneKit
import UIKit

/// Soft HT SoftBlackEyedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackEyedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBybBlooms(on: root)
        addBybStems(on: root)
        addBybLeaves(on: root)
        addBybBees(on: root)
        addBybDew(on: root)
        addBybGrass(on: root)
        addBybButterfly(on: root)
        addBybStone(on: root)
        addBybSoil(on: root)
        addBybCloth(on: root)
        addBybBase(on: root)
        addBybShadow(on: root)
        polishSoftBlackEyedBloomMaterials(on: root)
    }

    private static func addBybBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBybBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackEyedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBybStems(on root: SCNNode) {
        if root.childNode(withName: "htBybStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackEyedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBybLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBybLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackEyedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBybBees(on root: SCNNode) {
        if root.childNode(withName: "htBybBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackEyedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBybDew(on root: SCNNode) {
        if root.childNode(withName: "htBybDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackEyedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBybGrass(on root: SCNNode) {
        if root.childNode(withName: "htBybGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackEyedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBybButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBybButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackEyedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBybStone(on root: SCNNode) {
        if root.childNode(withName: "htBybStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackEyedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBybSoil(on root: SCNNode) {
        if root.childNode(withName: "htBybSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBybCloth(on root: SCNNode) {
        if root.childNode(withName: "htBybCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBybBase(on root: SCNNode) {
        if root.childNode(withName: "htBybBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBybShadow(on root: SCNNode) {
        if root.childNode(withName: "htBybShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBybShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackEyedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackEyedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
