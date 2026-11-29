import SceneKit
import UIKit

/// Soft HT SoftEarTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNBBlooms(on: root)
        addCNBStems(on: root)
        addCNBLeaves(on: root)
        addCNBBees(on: root)
        addCNBDew(on: root)
        addCNBGrass(on: root)
        addCNBButterfly(on: root)
        addCNBStone(on: root)
        addCNBSoil(on: root)
        addCNBCloth(on: root)
        addCNBBase(on: root)
        addCNBShadow(on: root)
        polishSoftEarTwitchMossCrestMaterials(on: root)
    }

    private static func addCNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNBStems(on root: SCNNode) {
        if root.childNode(withName: "htCNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNBBees(on root: SCNNode) {
        if root.childNode(withName: "htCNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNBDew(on root: SCNNode) {
        if root.childNode(withName: "htCNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNBStone(on root: SCNNode) {
        if root.childNode(withName: "htCNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNBBase(on root: SCNNode) {
        if root.childNode(withName: "htCNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
