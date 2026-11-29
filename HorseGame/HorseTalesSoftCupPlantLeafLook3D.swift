import SceneKit
import UIKit

/// Soft HT SoftCupPlantLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPlantLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCpfBlooms(on: root)
        addCpfStems(on: root)
        addCpfLeaves(on: root)
        addCpfBees(on: root)
        addCpfDew(on: root)
        addCpfGrass(on: root)
        addCpfButterfly(on: root)
        addCpfStone(on: root)
        addCpfSoil(on: root)
        addCpfCloth(on: root)
        addCpfBase(on: root)
        addCpfShadow(on: root)
        polishSoftCupPlantLeafMaterials(on: root)
    }

    private static func addCpfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPlantLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpfStems(on root: SCNNode) {
        if root.childNode(withName: "htCpfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPlantLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPlantLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpfBees(on root: SCNNode) {
        if root.childNode(withName: "htCpfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPlantLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpfDew(on root: SCNNode) {
        if root.childNode(withName: "htCpfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPlantLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpfGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPlantLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPlantLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpfStone(on root: SCNNode) {
        if root.childNode(withName: "htCpfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPlantLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpfSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpfCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpfBase(on root: SCNNode) {
        if root.childNode(withName: "htCpfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpfShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupPlantLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPlantLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
