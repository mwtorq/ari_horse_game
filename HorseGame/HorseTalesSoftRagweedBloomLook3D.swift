import SceneKit
import UIKit

/// Soft HT SoftRagweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRagweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addRgbBlooms(on: root)
        addRgbStems(on: root)
        addRgbLeaves(on: root)
        addRgbBees(on: root)
        addRgbDew(on: root)
        addRgbGrass(on: root)
        addRgbButterfly(on: root)
        addRgbStone(on: root)
        addRgbSoil(on: root)
        addRgbCloth(on: root)
        addRgbBase(on: root)
        addRgbShadow(on: root)
        polishSoftRagweedBloomMaterials(on: root)
    }

    private static func addRgbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRgbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRagweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgbStems(on root: SCNNode) {
        if root.childNode(withName: "htRgbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRagweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRgbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRgbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRagweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRgbBees(on root: SCNNode) {
        if root.childNode(withName: "htRgbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRagweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgbDew(on root: SCNNode) {
        if root.childNode(withName: "htRgbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRagweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRgbGrass(on root: SCNNode) {
        if root.childNode(withName: "htRgbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRagweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRgbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRgbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRagweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgbStone(on root: SCNNode) {
        if root.childNode(withName: "htRgbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRagweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRgbSoil(on root: SCNNode) {
        if root.childNode(withName: "htRgbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgbCloth(on root: SCNNode) {
        if root.childNode(withName: "htRgbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgbBase(on root: SCNNode) {
        if root.childNode(withName: "htRgbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgbShadow(on root: SCNNode) {
        if root.childNode(withName: "htRgbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRagweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
