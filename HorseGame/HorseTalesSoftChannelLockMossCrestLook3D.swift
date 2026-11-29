import SceneKit
import UIKit

/// Soft HT SoftChannelLockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChannelLockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWXBlooms(on: root)
        addCWXStems(on: root)
        addCWXLeaves(on: root)
        addCWXBees(on: root)
        addCWXDew(on: root)
        addCWXGrass(on: root)
        addCWXButterfly(on: root)
        addCWXStone(on: root)
        addCWXSoil(on: root)
        addCWXCloth(on: root)
        addCWXBase(on: root)
        addCWXShadow(on: root)
        polishSoftChannelLockMossCrestMaterials(on: root)
    }

    private static func addCWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChannelLockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWXStems(on root: SCNNode) {
        if root.childNode(withName: "htCWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChannelLockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChannelLockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWXBees(on root: SCNNode) {
        if root.childNode(withName: "htCWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChannelLockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWXDew(on root: SCNNode) {
        if root.childNode(withName: "htCWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChannelLockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChannelLockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChannelLockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWXStone(on root: SCNNode) {
        if root.childNode(withName: "htCWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChannelLockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChannelLockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChannelLockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWXBase(on root: SCNNode) {
        if root.childNode(withName: "htCWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChannelLockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChannelLockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChannelLockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
