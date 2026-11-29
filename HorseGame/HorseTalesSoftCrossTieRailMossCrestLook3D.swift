import SceneKit
import UIKit

/// Soft HT SoftCrossTieRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCXBlooms(on: root)
        addHCXStems(on: root)
        addHCXLeaves(on: root)
        addHCXBees(on: root)
        addHCXDew(on: root)
        addHCXGrass(on: root)
        addHCXButterfly(on: root)
        addHCXStone(on: root)
        addHCXSoil(on: root)
        addHCXCloth(on: root)
        addHCXBase(on: root)
        addHCXShadow(on: root)
        polishSoftCrossTieRailMossCrestMaterials(on: root)
    }

    private static func addHCXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCXStems(on root: SCNNode) {
        if root.childNode(withName: "htHCXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCXBees(on root: SCNNode) {
        if root.childNode(withName: "htHCXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCXDew(on root: SCNNode) {
        if root.childNode(withName: "htHCXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCXStone(on root: SCNNode) {
        if root.childNode(withName: "htHCXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCXBase(on root: SCNNode) {
        if root.childNode(withName: "htHCXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTieRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
