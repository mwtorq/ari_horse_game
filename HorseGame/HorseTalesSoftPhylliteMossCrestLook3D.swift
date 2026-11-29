import SceneKit
import UIKit

/// Soft HT SoftPhylliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhylliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLouBlooms(on: root)
        addLouStems(on: root)
        addLouLeaves(on: root)
        addLouBees(on: root)
        addLouDew(on: root)
        addLouGrass(on: root)
        addLouButterfly(on: root)
        addLouStone(on: root)
        addLouSoil(on: root)
        addLouCloth(on: root)
        addLouBase(on: root)
        addLouShadow(on: root)
        polishSoftPhylliteMossCrestMaterials(on: root)
    }

    private static func addLouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhylliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLouStems(on root: SCNNode) {
        if root.childNode(withName: "htLouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhylliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhylliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLouBees(on root: SCNNode) {
        if root.childNode(withName: "htLouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhylliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLouDew(on root: SCNNode) {
        if root.childNode(withName: "htLouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhylliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLouGrass(on root: SCNNode) {
        if root.childNode(withName: "htLouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhylliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhylliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLouStone(on root: SCNNode) {
        if root.childNode(withName: "htLouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhylliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLouSoil(on root: SCNNode) {
        if root.childNode(withName: "htLouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhylliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLouCloth(on root: SCNNode) {
        if root.childNode(withName: "htLouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhylliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLouBase(on root: SCNNode) {
        if root.childNode(withName: "htLouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhylliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLouShadow(on root: SCNNode) {
        if root.childNode(withName: "htLouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLouShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPhylliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhylliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
