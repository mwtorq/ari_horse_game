import SceneKit
import UIKit

/// Soft HT SoftPlantainLeafStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantainLeafStemLook3D {

    static func applyAll(on root: SCNNode) {
        addPlsBlooms(on: root)
        addPlsStems(on: root)
        addPlsLeaves(on: root)
        addPlsBees(on: root)
        addPlsDew(on: root)
        addPlsGrass(on: root)
        addPlsButterfly(on: root)
        addPlsStone(on: root)
        addPlsSoil(on: root)
        addPlsCloth(on: root)
        addPlsBase(on: root)
        addPlsShadow(on: root)
        polishSoftPlantainLeafStemMaterials(on: root)
    }

    private static func addPlsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPlsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantainLeafStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlsStems(on root: SCNNode) {
        if root.childNode(withName: "htPlsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantainLeafStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPlsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantainLeafStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPlsBees(on root: SCNNode) {
        if root.childNode(withName: "htPlsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantainLeafStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlsDew(on root: SCNNode) {
        if root.childNode(withName: "htPlsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantainLeafStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPlsGrass(on root: SCNNode) {
        if root.childNode(withName: "htPlsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantainLeafStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPlsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPlsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantainLeafStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlsStone(on root: SCNNode) {
        if root.childNode(withName: "htPlsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantainLeafStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlsSoil(on root: SCNNode) {
        if root.childNode(withName: "htPlsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainLeafStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlsCloth(on root: SCNNode) {
        if root.childNode(withName: "htPlsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainLeafStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlsBase(on root: SCNNode) {
        if root.childNode(withName: "htPlsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainLeafStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlsShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlsShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainLeafStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantainLeafStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
