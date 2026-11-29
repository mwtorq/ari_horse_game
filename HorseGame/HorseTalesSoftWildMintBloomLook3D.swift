import SceneKit
import UIKit

/// Soft HT SoftWildMintBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildMintBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addWmbBlooms(on: root)
        addWmbStems(on: root)
        addWmbLeaves(on: root)
        addWmbBees(on: root)
        addWmbDew(on: root)
        addWmbGrass(on: root)
        addWmbButterfly(on: root)
        addWmbStone(on: root)
        addWmbSoil(on: root)
        addWmbCloth(on: root)
        addWmbBase(on: root)
        addWmbShadow(on: root)
        polishSoftWildMintBloomMaterials(on: root)
    }

    private static func addWmbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildMintBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmbStems(on root: SCNNode) {
        if root.childNode(withName: "htWmbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildMintBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildMintBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmbBees(on root: SCNNode) {
        if root.childNode(withName: "htWmbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildMintBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmbDew(on root: SCNNode) {
        if root.childNode(withName: "htWmbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildMintBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmbGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildMintBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildMintBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmbStone(on root: SCNNode) {
        if root.childNode(withName: "htWmbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildMintBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmbSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmbCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmbBase(on root: SCNNode) {
        if root.childNode(withName: "htWmbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmbShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildMintBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
