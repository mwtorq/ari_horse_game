import SceneKit
import UIKit

/// Soft HT SoftRidgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRidBlooms(on: root)
        addRidStems(on: root)
        addRidLeaves(on: root)
        addRidBees(on: root)
        addRidDew(on: root)
        addRidGrass(on: root)
        addRidButterfly(on: root)
        addRidStone(on: root)
        addRidSoil(on: root)
        addRidCloth(on: root)
        addRidBase(on: root)
        addRidShadow(on: root)
        polishSoftRidgeMossCrestMaterials(on: root)
    }

    private static func addRidBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRidBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRidStems(on root: SCNNode) {
        if root.childNode(withName: "htRidStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRidLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRidLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRidBees(on root: SCNNode) {
        if root.childNode(withName: "htRidBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRidDew(on root: SCNNode) {
        if root.childNode(withName: "htRidDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRidGrass(on root: SCNNode) {
        if root.childNode(withName: "htRidGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRidButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRidButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRidStone(on root: SCNNode) {
        if root.childNode(withName: "htRidStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRidSoil(on root: SCNNode) {
        if root.childNode(withName: "htRidSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRidgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRidCloth(on root: SCNNode) {
        if root.childNode(withName: "htRidCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRidgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRidBase(on root: SCNNode) {
        if root.childNode(withName: "htRidBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRidgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRidShadow(on root: SCNNode) {
        if root.childNode(withName: "htRidShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRidShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRidgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
