import SceneKit
import UIKit

/// Soft HT SoftCupPlantBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPlantBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCpbBlooms(on: root)
        addCpbStems(on: root)
        addCpbLeaves(on: root)
        addCpbBees(on: root)
        addCpbDew(on: root)
        addCpbGrass(on: root)
        addCpbButterfly(on: root)
        addCpbStone(on: root)
        addCpbSoil(on: root)
        addCpbCloth(on: root)
        addCpbBase(on: root)
        addCpbShadow(on: root)
        polishSoftCupPlantBloomMaterials(on: root)
    }

    private static func addCpbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPlantBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpbStems(on root: SCNNode) {
        if root.childNode(withName: "htCpbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPlantBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPlantBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpbBees(on root: SCNNode) {
        if root.childNode(withName: "htCpbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPlantBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpbDew(on root: SCNNode) {
        if root.childNode(withName: "htCpbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPlantBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPlantBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPlantBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpbStone(on root: SCNNode) {
        if root.childNode(withName: "htCpbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPlantBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpbBase(on root: SCNNode) {
        if root.childNode(withName: "htCpbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPlantBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
