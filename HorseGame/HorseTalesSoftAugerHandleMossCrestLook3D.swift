import SceneKit
import UIKit

/// Soft HT SoftAugerHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAugerHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLEBlooms(on: root)
        addDLEStems(on: root)
        addDLELeaves(on: root)
        addDLEBees(on: root)
        addDLEDew(on: root)
        addDLEGrass(on: root)
        addDLEButterfly(on: root)
        addDLEStone(on: root)
        addDLESoil(on: root)
        addDLECloth(on: root)
        addDLEBase(on: root)
        addDLEShadow(on: root)
        polishSoftAugerHandleMossCrestMaterials(on: root)
    }

    private static func addDLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAugerHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLEStems(on root: SCNNode) {
        if root.childNode(withName: "htDLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAugerHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAugerHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLEBees(on root: SCNNode) {
        if root.childNode(withName: "htDLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAugerHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLEDew(on root: SCNNode) {
        if root.childNode(withName: "htDLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAugerHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAugerHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAugerHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLEStone(on root: SCNNode) {
        if root.childNode(withName: "htDLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAugerHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLESoil(on root: SCNNode) {
        if root.childNode(withName: "htDLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAugerHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLECloth(on root: SCNNode) {
        if root.childNode(withName: "htDLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAugerHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLEBase(on root: SCNNode) {
        if root.childNode(withName: "htDLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAugerHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAugerHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAugerHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
