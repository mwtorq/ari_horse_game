import SceneKit
import UIKit

/// Soft HT SoftSmartweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmartweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSmzBlooms(on: root)
        addSmzStems(on: root)
        addSmzLeaves(on: root)
        addSmzBees(on: root)
        addSmzDew(on: root)
        addSmzGrass(on: root)
        addSmzButterfly(on: root)
        addSmzStone(on: root)
        addSmzSoil(on: root)
        addSmzCloth(on: root)
        addSmzBase(on: root)
        addSmzShadow(on: root)
        polishSoftSmartweedBloomMaterials(on: root)
    }

    private static func addSmzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmartweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmzStems(on root: SCNNode) {
        if root.childNode(withName: "htSmzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmartweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmartweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmzBees(on root: SCNNode) {
        if root.childNode(withName: "htSmzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmartweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmzDew(on root: SCNNode) {
        if root.childNode(withName: "htSmzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmartweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmzGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmartweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmartweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmzStone(on root: SCNNode) {
        if root.childNode(withName: "htSmzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmartweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmzSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmzCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmzBase(on root: SCNNode) {
        if root.childNode(withName: "htSmzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmzShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmzShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSmartweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmartweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
