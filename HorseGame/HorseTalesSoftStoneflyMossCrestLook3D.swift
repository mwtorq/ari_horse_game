import SceneKit
import UIKit

/// Soft HT SoftStoneflyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoneflyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbpBlooms(on: root)
        addMbpStems(on: root)
        addMbpLeaves(on: root)
        addMbpBees(on: root)
        addMbpDew(on: root)
        addMbpGrass(on: root)
        addMbpButterfly(on: root)
        addMbpStone(on: root)
        addMbpSoil(on: root)
        addMbpCloth(on: root)
        addMbpBase(on: root)
        addMbpShadow(on: root)
        polishSoftStoneflyMossCrestMaterials(on: root)
    }

    private static func addMbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoneflyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbpStems(on root: SCNNode) {
        if root.childNode(withName: "htMbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoneflyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoneflyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbpBees(on root: SCNNode) {
        if root.childNode(withName: "htMbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoneflyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbpDew(on root: SCNNode) {
        if root.childNode(withName: "htMbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoneflyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoneflyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoneflyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbpStone(on root: SCNNode) {
        if root.childNode(withName: "htMbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoneflyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStoneflyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStoneflyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbpBase(on root: SCNNode) {
        if root.childNode(withName: "htMbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStoneflyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbpShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStoneflyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoneflyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
