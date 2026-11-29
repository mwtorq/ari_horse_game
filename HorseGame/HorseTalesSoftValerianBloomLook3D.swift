import SceneKit
import UIKit

/// Soft HT SoftValerianBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValerianBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addVlbBlooms(on: root)
        addVlbStems(on: root)
        addVlbLeaves(on: root)
        addVlbBees(on: root)
        addVlbDew(on: root)
        addVlbGrass(on: root)
        addVlbButterfly(on: root)
        addVlbStone(on: root)
        addVlbSoil(on: root)
        addVlbCloth(on: root)
        addVlbBase(on: root)
        addVlbShadow(on: root)
        polishSoftValerianBloomMaterials(on: root)
    }

    private static func addVlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softValerianBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlbStems(on root: SCNNode) {
        if root.childNode(withName: "htVlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softValerianBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softValerianBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVlbBees(on root: SCNNode) {
        if root.childNode(withName: "htVlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softValerianBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlbDew(on root: SCNNode) {
        if root.childNode(withName: "htVlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softValerianBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htVlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softValerianBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softValerianBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlbStone(on root: SCNNode) {
        if root.childNode(withName: "htVlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softValerianBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htVlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htVlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlbBase(on root: SCNNode) {
        if root.childNode(withName: "htVlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htVlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValerianBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
