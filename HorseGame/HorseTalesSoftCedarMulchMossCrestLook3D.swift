import SceneKit
import UIKit

/// Soft HT SoftCedarMulchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCedarMulchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDONBlooms(on: root)
        addDONStems(on: root)
        addDONLeaves(on: root)
        addDONBees(on: root)
        addDONDew(on: root)
        addDONGrass(on: root)
        addDONButterfly(on: root)
        addDONStone(on: root)
        addDONSoil(on: root)
        addDONCloth(on: root)
        addDONBase(on: root)
        addDONShadow(on: root)
        polishSoftCedarMulchMossCrestMaterials(on: root)
    }

    private static func addDONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCedarMulchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDONStems(on root: SCNNode) {
        if root.childNode(withName: "htDONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCedarMulchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCedarMulchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDONBees(on root: SCNNode) {
        if root.childNode(withName: "htDONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCedarMulchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDONDew(on root: SCNNode) {
        if root.childNode(withName: "htDONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCedarMulchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDONGrass(on root: SCNNode) {
        if root.childNode(withName: "htDONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCedarMulchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCedarMulchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDONStone(on root: SCNNode) {
        if root.childNode(withName: "htDONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCedarMulchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDONSoil(on root: SCNNode) {
        if root.childNode(withName: "htDONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCedarMulchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDONCloth(on root: SCNNode) {
        if root.childNode(withName: "htDONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCedarMulchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDONBase(on root: SCNNode) {
        if root.childNode(withName: "htDONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCedarMulchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDONShadow(on root: SCNNode) {
        if root.childNode(withName: "htDONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDONShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCedarMulchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCedarMulchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
