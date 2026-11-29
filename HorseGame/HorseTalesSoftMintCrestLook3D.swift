import SceneKit
import UIKit

/// Soft HT SoftMintCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMintCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMnuBlooms(on: root)
        addMnuStems(on: root)
        addMnuLeaves(on: root)
        addMnuBees(on: root)
        addMnuDew(on: root)
        addMnuGrass(on: root)
        addMnuButterfly(on: root)
        addMnuStone(on: root)
        addMnuSoil(on: root)
        addMnuCloth(on: root)
        addMnuBase(on: root)
        addMnuShadow(on: root)
        polishSoftMintCrestMaterials(on: root)
    }

    private static func addMnuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMnuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMintCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnuStems(on root: SCNNode) {
        if root.childNode(withName: "htMnuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMintCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMnuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMintCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMnuBees(on root: SCNNode) {
        if root.childNode(withName: "htMnuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMintCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnuDew(on root: SCNNode) {
        if root.childNode(withName: "htMnuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMintCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMnuGrass(on root: SCNNode) {
        if root.childNode(withName: "htMnuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMintCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMnuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMnuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMintCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnuStone(on root: SCNNode) {
        if root.childNode(withName: "htMnuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMintCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnuSoil(on root: SCNNode) {
        if root.childNode(withName: "htMnuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnuCloth(on root: SCNNode) {
        if root.childNode(withName: "htMnuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnuBase(on root: SCNNode) {
        if root.childNode(withName: "htMnuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnuShadow(on root: SCNNode) {
        if root.childNode(withName: "htMnuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMintCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
