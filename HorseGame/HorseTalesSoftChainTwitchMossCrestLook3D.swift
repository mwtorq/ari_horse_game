import SceneKit
import UIKit

/// Soft HT SoftChainTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMZBlooms(on: root)
        addCMZStems(on: root)
        addCMZLeaves(on: root)
        addCMZBees(on: root)
        addCMZDew(on: root)
        addCMZGrass(on: root)
        addCMZButterfly(on: root)
        addCMZStone(on: root)
        addCMZSoil(on: root)
        addCMZCloth(on: root)
        addCMZBase(on: root)
        addCMZShadow(on: root)
        polishSoftChainTwitchMossCrestMaterials(on: root)
    }

    private static func addCMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMZStems(on root: SCNNode) {
        if root.childNode(withName: "htCMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMZBees(on root: SCNNode) {
        if root.childNode(withName: "htCMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMZDew(on root: SCNNode) {
        if root.childNode(withName: "htCMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMZStone(on root: SCNNode) {
        if root.childNode(withName: "htCMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMZBase(on root: SCNNode) {
        if root.childNode(withName: "htCMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChainTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
