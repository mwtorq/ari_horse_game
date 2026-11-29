import SceneKit
import UIKit

/// Soft HT SoftMintPatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMintPatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSekBlooms(on: root)
        addSekStems(on: root)
        addSekLeaves(on: root)
        addSekBees(on: root)
        addSekDew(on: root)
        addSekGrass(on: root)
        addSekButterfly(on: root)
        addSekStone(on: root)
        addSekSoil(on: root)
        addSekCloth(on: root)
        addSekBase(on: root)
        addSekShadow(on: root)
        polishSoftMintPatchMossCrestMaterials(on: root)
    }

    private static func addSekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMintPatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSekStems(on root: SCNNode) {
        if root.childNode(withName: "htSekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMintPatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMintPatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSekBees(on root: SCNNode) {
        if root.childNode(withName: "htSekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMintPatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSekDew(on root: SCNNode) {
        if root.childNode(withName: "htSekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMintPatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSekGrass(on root: SCNNode) {
        if root.childNode(withName: "htSekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMintPatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMintPatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSekStone(on root: SCNNode) {
        if root.childNode(withName: "htSekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMintPatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSekSoil(on root: SCNNode) {
        if root.childNode(withName: "htSekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMintPatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSekCloth(on root: SCNNode) {
        if root.childNode(withName: "htSekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMintPatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSekBase(on root: SCNNode) {
        if root.childNode(withName: "htSekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMintPatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSekShadow(on root: SCNNode) {
        if root.childNode(withName: "htSekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSekShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMintPatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMintPatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
