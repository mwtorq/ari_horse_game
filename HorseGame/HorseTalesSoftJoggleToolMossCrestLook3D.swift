import SceneKit
import UIKit

/// Soft HT SoftJoggleToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoggleToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVBBlooms(on: root)
        addEVBStems(on: root)
        addEVBLeaves(on: root)
        addEVBBees(on: root)
        addEVBDew(on: root)
        addEVBGrass(on: root)
        addEVBButterfly(on: root)
        addEVBStone(on: root)
        addEVBSoil(on: root)
        addEVBCloth(on: root)
        addEVBBase(on: root)
        addEVBShadow(on: root)
        polishSoftJoggleToolMossCrestMaterials(on: root)
    }

    private static func addEVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoggleToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVBStems(on root: SCNNode) {
        if root.childNode(withName: "htEVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoggleToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoggleToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVBBees(on root: SCNNode) {
        if root.childNode(withName: "htEVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoggleToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVBDew(on root: SCNNode) {
        if root.childNode(withName: "htEVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoggleToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoggleToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoggleToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVBStone(on root: SCNNode) {
        if root.childNode(withName: "htEVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoggleToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJoggleToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJoggleToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVBBase(on root: SCNNode) {
        if root.childNode(withName: "htEVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJoggleToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJoggleToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoggleToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
