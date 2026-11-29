import SceneKit
import UIKit

/// Soft HT SoftHorsemintBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorsemintBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addHmbBlooms(on: root)
        addHmbStems(on: root)
        addHmbLeaves(on: root)
        addHmbBees(on: root)
        addHmbDew(on: root)
        addHmbGrass(on: root)
        addHmbButterfly(on: root)
        addHmbStone(on: root)
        addHmbSoil(on: root)
        addHmbCloth(on: root)
        addHmbBase(on: root)
        addHmbShadow(on: root)
        polishSoftHorsemintBloomMaterials(on: root)
    }

    private static func addHmbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorsemintBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmbStems(on root: SCNNode) {
        if root.childNode(withName: "htHmbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorsemintBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorsemintBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmbBees(on root: SCNNode) {
        if root.childNode(withName: "htHmbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorsemintBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmbDew(on root: SCNNode) {
        if root.childNode(withName: "htHmbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorsemintBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmbGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorsemintBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorsemintBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmbStone(on root: SCNNode) {
        if root.childNode(withName: "htHmbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorsemintBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmbSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmbCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmbBase(on root: SCNNode) {
        if root.childNode(withName: "htHmbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmbShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorsemintBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
