import SceneKit
import UIKit

/// Soft HT SoftPlantainBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantainBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPlbBlooms(on: root)
        addPlbStems(on: root)
        addPlbLeaves(on: root)
        addPlbBees(on: root)
        addPlbDew(on: root)
        addPlbGrass(on: root)
        addPlbButterfly(on: root)
        addPlbStone(on: root)
        addPlbSoil(on: root)
        addPlbCloth(on: root)
        addPlbBase(on: root)
        addPlbShadow(on: root)
        polishSoftPlantainBloomMaterials(on: root)
    }

    private static func addPlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantainBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlbStems(on root: SCNNode) {
        if root.childNode(withName: "htPlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantainBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantainBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPlbBees(on root: SCNNode) {
        if root.childNode(withName: "htPlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantainBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlbDew(on root: SCNNode) {
        if root.childNode(withName: "htPlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantainBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantainBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantainBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlbStone(on root: SCNNode) {
        if root.childNode(withName: "htPlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantainBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlbBase(on root: SCNNode) {
        if root.childNode(withName: "htPlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantainBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
