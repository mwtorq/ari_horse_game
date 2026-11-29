import SceneKit
import UIKit

/// Soft HT SoftKnotweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnotweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addKwbBlooms(on: root)
        addKwbStems(on: root)
        addKwbLeaves(on: root)
        addKwbBees(on: root)
        addKwbDew(on: root)
        addKwbGrass(on: root)
        addKwbButterfly(on: root)
        addKwbStone(on: root)
        addKwbSoil(on: root)
        addKwbCloth(on: root)
        addKwbBase(on: root)
        addKwbShadow(on: root)
        polishSoftKnotweedBloomMaterials(on: root)
    }

    private static func addKwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnotweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwbStems(on root: SCNNode) {
        if root.childNode(withName: "htKwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnotweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnotweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKwbBees(on root: SCNNode) {
        if root.childNode(withName: "htKwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnotweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwbDew(on root: SCNNode) {
        if root.childNode(withName: "htKwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnotweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htKwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnotweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnotweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwbStone(on root: SCNNode) {
        if root.childNode(withName: "htKwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnotweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htKwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htKwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwbBase(on root: SCNNode) {
        if root.childNode(withName: "htKwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htKwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKnotweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnotweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
