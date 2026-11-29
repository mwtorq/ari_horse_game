import SceneKit
import UIKit

/// Soft HT SoftMonzoniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonzoniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXwiBlooms(on: root)
        addXwiStems(on: root)
        addXwiLeaves(on: root)
        addXwiBees(on: root)
        addXwiDew(on: root)
        addXwiGrass(on: root)
        addXwiButterfly(on: root)
        addXwiStone(on: root)
        addXwiSoil(on: root)
        addXwiCloth(on: root)
        addXwiBase(on: root)
        addXwiShadow(on: root)
        polishSoftMonzoniteMossCrestMaterials(on: root)
    }

    private static func addXwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonzoniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXwiStems(on root: SCNNode) {
        if root.childNode(withName: "htXwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonzoniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonzoniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXwiBees(on root: SCNNode) {
        if root.childNode(withName: "htXwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonzoniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXwiDew(on root: SCNNode) {
        if root.childNode(withName: "htXwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonzoniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonzoniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonzoniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXwiStone(on root: SCNNode) {
        if root.childNode(withName: "htXwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonzoniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonzoniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonzoniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXwiBase(on root: SCNNode) {
        if root.childNode(withName: "htXwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonzoniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXwiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonzoniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonzoniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
