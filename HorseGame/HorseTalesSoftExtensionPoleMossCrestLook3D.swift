import SceneKit
import UIKit

/// Soft HT SoftExtensionPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExtensionPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHUBlooms(on: root)
        addDHUStems(on: root)
        addDHULeaves(on: root)
        addDHUBees(on: root)
        addDHUDew(on: root)
        addDHUGrass(on: root)
        addDHUButterfly(on: root)
        addDHUStone(on: root)
        addDHUSoil(on: root)
        addDHUCloth(on: root)
        addDHUBase(on: root)
        addDHUShadow(on: root)
        polishSoftExtensionPoleMossCrestMaterials(on: root)
    }

    private static func addDHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softExtensionPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHUStems(on root: SCNNode) {
        if root.childNode(withName: "htDHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softExtensionPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softExtensionPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHUBees(on root: SCNNode) {
        if root.childNode(withName: "htDHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softExtensionPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHUDew(on root: SCNNode) {
        if root.childNode(withName: "htDHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softExtensionPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softExtensionPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softExtensionPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHUStone(on root: SCNNode) {
        if root.childNode(withName: "htDHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softExtensionPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softExtensionPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softExtensionPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHUBase(on root: SCNNode) {
        if root.childNode(withName: "htDHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softExtensionPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softExtensionPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExtensionPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
