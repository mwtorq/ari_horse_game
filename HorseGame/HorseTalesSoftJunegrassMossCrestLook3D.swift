import SceneKit
import UIKit

/// Soft HT SoftJunegrassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJunegrassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbxBlooms(on: root)
        addMbxStems(on: root)
        addMbxLeaves(on: root)
        addMbxBees(on: root)
        addMbxDew(on: root)
        addMbxGrass(on: root)
        addMbxButterfly(on: root)
        addMbxStone(on: root)
        addMbxSoil(on: root)
        addMbxCloth(on: root)
        addMbxBase(on: root)
        addMbxShadow(on: root)
        polishSoftJunegrassMossCrestMaterials(on: root)
    }

    private static func addMbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJunegrassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbxStems(on root: SCNNode) {
        if root.childNode(withName: "htMbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJunegrassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJunegrassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbxBees(on root: SCNNode) {
        if root.childNode(withName: "htMbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJunegrassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbxDew(on root: SCNNode) {
        if root.childNode(withName: "htMbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJunegrassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJunegrassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJunegrassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbxStone(on root: SCNNode) {
        if root.childNode(withName: "htMbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJunegrassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJunegrassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJunegrassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbxBase(on root: SCNNode) {
        if root.childNode(withName: "htMbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJunegrassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJunegrassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJunegrassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
