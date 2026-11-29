import SceneKit
import UIKit

/// Soft HT SoftDandelionBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDandelionBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addDlbBlooms(on: root)
        addDlbStems(on: root)
        addDlbLeaves(on: root)
        addDlbBees(on: root)
        addDlbDew(on: root)
        addDlbGrass(on: root)
        addDlbButterfly(on: root)
        addDlbStone(on: root)
        addDlbSoil(on: root)
        addDlbCloth(on: root)
        addDlbBase(on: root)
        addDlbShadow(on: root)
        polishSoftDandelionBloomMaterials(on: root)
    }

    private static func addDlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDandelionBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlbStems(on root: SCNNode) {
        if root.childNode(withName: "htDlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDandelionBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDandelionBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDlbBees(on root: SCNNode) {
        if root.childNode(withName: "htDlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDandelionBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlbDew(on root: SCNNode) {
        if root.childNode(withName: "htDlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDandelionBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htDlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDandelionBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDandelionBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlbStone(on root: SCNNode) {
        if root.childNode(withName: "htDlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDandelionBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htDlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htDlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDlbBase(on root: SCNNode) {
        if root.childNode(withName: "htDlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htDlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDandelionBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
