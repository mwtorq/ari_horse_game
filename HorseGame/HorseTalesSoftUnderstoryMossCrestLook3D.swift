import SceneKit
import UIKit

/// Soft HT SoftUnderstoryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUnderstoryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUndBlooms(on: root)
        addUndStems(on: root)
        addUndLeaves(on: root)
        addUndBees(on: root)
        addUndDew(on: root)
        addUndGrass(on: root)
        addUndButterfly(on: root)
        addUndStone(on: root)
        addUndSoil(on: root)
        addUndCloth(on: root)
        addUndBase(on: root)
        addUndShadow(on: root)
        polishSoftUnderstoryMossCrestMaterials(on: root)
    }

    private static func addUndBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUndBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUnderstoryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUndStems(on root: SCNNode) {
        if root.childNode(withName: "htUndStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUnderstoryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUndLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUndLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUnderstoryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUndBees(on root: SCNNode) {
        if root.childNode(withName: "htUndBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUnderstoryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUndDew(on root: SCNNode) {
        if root.childNode(withName: "htUndDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUnderstoryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUndGrass(on root: SCNNode) {
        if root.childNode(withName: "htUndGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUnderstoryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUndButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUndButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUnderstoryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUndStone(on root: SCNNode) {
        if root.childNode(withName: "htUndStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUnderstoryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUndSoil(on root: SCNNode) {
        if root.childNode(withName: "htUndSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUnderstoryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUndCloth(on root: SCNNode) {
        if root.childNode(withName: "htUndCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUnderstoryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUndBase(on root: SCNNode) {
        if root.childNode(withName: "htUndBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUnderstoryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUndShadow(on root: SCNNode) {
        if root.childNode(withName: "htUndShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUndShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUnderstoryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUnderstoryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
