import SceneKit
import UIKit

/// Soft HT SoftDenseBlazingBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenseBlazingBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addDbbBlooms(on: root)
        addDbbStems(on: root)
        addDbbLeaves(on: root)
        addDbbBees(on: root)
        addDbbDew(on: root)
        addDbbGrass(on: root)
        addDbbButterfly(on: root)
        addDbbStone(on: root)
        addDbbSoil(on: root)
        addDbbCloth(on: root)
        addDbbBase(on: root)
        addDbbShadow(on: root)
        polishSoftDenseBlazingBloomMaterials(on: root)
    }

    private static func addDbbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenseBlazingBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbbStems(on root: SCNNode) {
        if root.childNode(withName: "htDbbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenseBlazingBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenseBlazingBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbbBees(on root: SCNNode) {
        if root.childNode(withName: "htDbbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenseBlazingBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbbDew(on root: SCNNode) {
        if root.childNode(withName: "htDbbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenseBlazingBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbbGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenseBlazingBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenseBlazingBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbbStone(on root: SCNNode) {
        if root.childNode(withName: "htDbbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenseBlazingBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbbSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbbCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbbBase(on root: SCNNode) {
        if root.childNode(withName: "htDbbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbbShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenseBlazingBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
