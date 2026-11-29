import SceneKit
import UIKit

/// Soft HT SoftChickweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCwbBlooms(on: root)
        addCwbStems(on: root)
        addCwbLeaves(on: root)
        addCwbBees(on: root)
        addCwbDew(on: root)
        addCwbGrass(on: root)
        addCwbButterfly(on: root)
        addCwbStone(on: root)
        addCwbSoil(on: root)
        addCwbCloth(on: root)
        addCwbBase(on: root)
        addCwbShadow(on: root)
        polishSoftChickweedBloomMaterials(on: root)
    }

    private static func addCwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwbStems(on root: SCNNode) {
        if root.childNode(withName: "htCwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwbBees(on root: SCNNode) {
        if root.childNode(withName: "htCwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwbDew(on root: SCNNode) {
        if root.childNode(withName: "htCwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwbStone(on root: SCNNode) {
        if root.childNode(withName: "htCwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwbBase(on root: SCNNode) {
        if root.childNode(withName: "htCwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
