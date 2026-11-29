import SceneKit
import UIKit

/// Soft HT SoftCupPlantStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPlantStemLook3D {

    static func applyAll(on root: SCNNode) {
        addCptBlooms(on: root)
        addCptStems(on: root)
        addCptLeaves(on: root)
        addCptBees(on: root)
        addCptDew(on: root)
        addCptGrass(on: root)
        addCptButterfly(on: root)
        addCptStone(on: root)
        addCptSoil(on: root)
        addCptCloth(on: root)
        addCptBase(on: root)
        addCptShadow(on: root)
        polishSoftCupPlantStemMaterials(on: root)
    }

    private static func addCptBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCptBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPlantStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCptStems(on root: SCNNode) {
        if root.childNode(withName: "htCptStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPlantStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCptLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCptLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPlantStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCptBees(on root: SCNNode) {
        if root.childNode(withName: "htCptBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPlantStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCptDew(on root: SCNNode) {
        if root.childNode(withName: "htCptDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPlantStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCptGrass(on root: SCNNode) {
        if root.childNode(withName: "htCptGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPlantStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCptButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCptButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPlantStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCptStone(on root: SCNNode) {
        if root.childNode(withName: "htCptStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPlantStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCptSoil(on root: SCNNode) {
        if root.childNode(withName: "htCptSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCptCloth(on root: SCNNode) {
        if root.childNode(withName: "htCptCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCptBase(on root: SCNNode) {
        if root.childNode(withName: "htCptBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCptShadow(on root: SCNNode) {
        if root.childNode(withName: "htCptShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCptShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPlantStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
