import SceneKit
import UIKit

/// Soft HT SoftPastureLaneBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureLaneBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZXBlooms(on: root)
        addGZXStems(on: root)
        addGZXLeaves(on: root)
        addGZXBees(on: root)
        addGZXDew(on: root)
        addGZXGrass(on: root)
        addGZXButterfly(on: root)
        addGZXStone(on: root)
        addGZXSoil(on: root)
        addGZXCloth(on: root)
        addGZXBase(on: root)
        addGZXShadow(on: root)
        polishSoftPastureLaneBarnMossCrestMaterials(on: root)
    }

    private static func addGZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureLaneBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZXStems(on root: SCNNode) {
        if root.childNode(withName: "htGZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureLaneBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureLaneBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZXBees(on root: SCNNode) {
        if root.childNode(withName: "htGZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureLaneBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZXDew(on root: SCNNode) {
        if root.childNode(withName: "htGZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureLaneBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureLaneBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureLaneBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZXStone(on root: SCNNode) {
        if root.childNode(withName: "htGZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureLaneBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureLaneBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureLaneBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZXBase(on root: SCNNode) {
        if root.childNode(withName: "htGZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureLaneBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureLaneBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureLaneBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
