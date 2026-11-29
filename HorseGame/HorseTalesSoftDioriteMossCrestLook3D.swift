import SceneKit
import UIKit

/// Soft HT SoftDioriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDioriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPwiBlooms(on: root)
        addPwiStems(on: root)
        addPwiLeaves(on: root)
        addPwiBees(on: root)
        addPwiDew(on: root)
        addPwiGrass(on: root)
        addPwiButterfly(on: root)
        addPwiStone(on: root)
        addPwiSoil(on: root)
        addPwiCloth(on: root)
        addPwiBase(on: root)
        addPwiShadow(on: root)
        polishSoftDioriteMossCrestMaterials(on: root)
    }

    private static func addPwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDioriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwiStems(on root: SCNNode) {
        if root.childNode(withName: "htPwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDioriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDioriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPwiBees(on root: SCNNode) {
        if root.childNode(withName: "htPwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDioriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwiDew(on root: SCNNode) {
        if root.childNode(withName: "htPwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDioriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htPwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDioriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDioriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwiStone(on root: SCNNode) {
        if root.childNode(withName: "htPwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDioriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htPwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDioriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htPwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDioriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwiBase(on root: SCNNode) {
        if root.childNode(withName: "htPwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDioriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htPwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDioriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDioriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
