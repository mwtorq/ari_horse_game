import SceneKit
import UIKit

/// Soft HT SoftLycopodiumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLycopodiumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLaaBlooms(on: root)
        addLaaStems(on: root)
        addLaaLeaves(on: root)
        addLaaBees(on: root)
        addLaaDew(on: root)
        addLaaGrass(on: root)
        addLaaButterfly(on: root)
        addLaaStone(on: root)
        addLaaSoil(on: root)
        addLaaCloth(on: root)
        addLaaBase(on: root)
        addLaaShadow(on: root)
        polishSoftLycopodiumCrestMaterials(on: root)
    }

    private static func addLaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLycopodiumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaaStems(on root: SCNNode) {
        if root.childNode(withName: "htLaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLycopodiumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLycopodiumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLaaBees(on root: SCNNode) {
        if root.childNode(withName: "htLaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLycopodiumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaaDew(on root: SCNNode) {
        if root.childNode(withName: "htLaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLycopodiumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htLaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLycopodiumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLycopodiumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaaStone(on root: SCNNode) {
        if root.childNode(withName: "htLaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLycopodiumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htLaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycopodiumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htLaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycopodiumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaaBase(on root: SCNNode) {
        if root.childNode(withName: "htLaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycopodiumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htLaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycopodiumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLycopodiumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
