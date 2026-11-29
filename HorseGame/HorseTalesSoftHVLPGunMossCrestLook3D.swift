import SceneKit
import UIKit

/// Soft HT SoftHVLPGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHVLPGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHXBlooms(on: root)
        addDHXStems(on: root)
        addDHXLeaves(on: root)
        addDHXBees(on: root)
        addDHXDew(on: root)
        addDHXGrass(on: root)
        addDHXButterfly(on: root)
        addDHXStone(on: root)
        addDHXSoil(on: root)
        addDHXCloth(on: root)
        addDHXBase(on: root)
        addDHXShadow(on: root)
        polishSoftHVLPGunMossCrestMaterials(on: root)
    }

    private static func addDHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHVLPGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHXStems(on root: SCNNode) {
        if root.childNode(withName: "htDHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHVLPGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHVLPGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHXBees(on root: SCNNode) {
        if root.childNode(withName: "htDHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHVLPGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHXDew(on root: SCNNode) {
        if root.childNode(withName: "htDHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHVLPGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHVLPGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHVLPGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHXStone(on root: SCNNode) {
        if root.childNode(withName: "htDHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHVLPGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHVLPGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHVLPGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHXBase(on root: SCNNode) {
        if root.childNode(withName: "htDHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHVLPGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHVLPGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHVLPGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
