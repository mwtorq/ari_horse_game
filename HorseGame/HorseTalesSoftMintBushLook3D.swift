import SceneKit
import UIKit

/// Soft HT SoftMintBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMintBushLook3D {

    static func applyAll(on root: SCNNode) {
        addSmbBlooms(on: root)
        addSmbStems(on: root)
        addSmbLeaves(on: root)
        addSmbBees(on: root)
        addSmbDew(on: root)
        addSmbGrass(on: root)
        addSmbButterfly(on: root)
        addSmbStone(on: root)
        addSmbSoil(on: root)
        addSmbCloth(on: root)
        addSmbBase(on: root)
        addSmbShadow(on: root)
        polishSoftMintBushMaterials(on: root)
    }

    private static func addSmbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMintBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmbStems(on root: SCNNode) {
        if root.childNode(withName: "htSmbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMintBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMintBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmbBees(on root: SCNNode) {
        if root.childNode(withName: "htSmbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMintBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmbDew(on root: SCNNode) {
        if root.childNode(withName: "htSmbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMintBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMintBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMintBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmbStone(on root: SCNNode) {
        if root.childNode(withName: "htSmbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMintBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmbBase(on root: SCNNode) {
        if root.childNode(withName: "htSmbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMintBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
