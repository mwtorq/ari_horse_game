import SceneKit
import UIKit

/// Soft HT SoftLeadplantBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadplantBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addLpbBlooms(on: root)
        addLpbStems(on: root)
        addLpbLeaves(on: root)
        addLpbBees(on: root)
        addLpbDew(on: root)
        addLpbGrass(on: root)
        addLpbButterfly(on: root)
        addLpbStone(on: root)
        addLpbSoil(on: root)
        addLpbCloth(on: root)
        addLpbBase(on: root)
        addLpbShadow(on: root)
        polishSoftLeadplantBloomMaterials(on: root)
    }

    private static func addLpbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLpbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadplantBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpbStems(on root: SCNNode) {
        if root.childNode(withName: "htLpbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadplantBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLpbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadplantBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLpbBees(on root: SCNNode) {
        if root.childNode(withName: "htLpbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadplantBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpbDew(on root: SCNNode) {
        if root.childNode(withName: "htLpbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadplantBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLpbGrass(on root: SCNNode) {
        if root.childNode(withName: "htLpbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadplantBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLpbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLpbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadplantBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpbStone(on root: SCNNode) {
        if root.childNode(withName: "htLpbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadplantBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpbSoil(on root: SCNNode) {
        if root.childNode(withName: "htLpbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpbCloth(on root: SCNNode) {
        if root.childNode(withName: "htLpbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpbBase(on root: SCNNode) {
        if root.childNode(withName: "htLpbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpbShadow(on root: SCNNode) {
        if root.childNode(withName: "htLpbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadplantBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
