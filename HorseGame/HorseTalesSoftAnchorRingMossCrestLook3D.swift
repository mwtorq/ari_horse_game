import SceneKit
import UIKit

/// Soft HT SoftAnchorRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnchorRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKtqBlooms(on: root)
        addKtqStems(on: root)
        addKtqLeaves(on: root)
        addKtqBees(on: root)
        addKtqDew(on: root)
        addKtqGrass(on: root)
        addKtqButterfly(on: root)
        addKtqStone(on: root)
        addKtqSoil(on: root)
        addKtqCloth(on: root)
        addKtqBase(on: root)
        addKtqShadow(on: root)
        polishSoftAnchorRingMossCrestMaterials(on: root)
    }

    private static func addKtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnchorRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtqStems(on root: SCNNode) {
        if root.childNode(withName: "htKtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnchorRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnchorRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKtqBees(on root: SCNNode) {
        if root.childNode(withName: "htKtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnchorRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtqDew(on root: SCNNode) {
        if root.childNode(withName: "htKtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnchorRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htKtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnchorRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnchorRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtqStone(on root: SCNNode) {
        if root.childNode(withName: "htKtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnchorRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htKtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnchorRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htKtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnchorRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtqBase(on root: SCNNode) {
        if root.childNode(withName: "htKtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnchorRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htKtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnchorRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnchorRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
