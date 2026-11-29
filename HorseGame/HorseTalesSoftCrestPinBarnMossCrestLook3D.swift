import SceneKit
import UIKit

/// Soft HT SoftCrestPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVXBlooms(on: root)
        addJVXStems(on: root)
        addJVXLeaves(on: root)
        addJVXBees(on: root)
        addJVXDew(on: root)
        addJVXGrass(on: root)
        addJVXButterfly(on: root)
        addJVXStone(on: root)
        addJVXSoil(on: root)
        addJVXCloth(on: root)
        addJVXBase(on: root)
        addJVXShadow(on: root)
        polishSoftCrestPinBarnMossCrestMaterials(on: root)
    }

    private static func addJVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVXStems(on root: SCNNode) {
        if root.childNode(withName: "htJVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVXBees(on root: SCNNode) {
        if root.childNode(withName: "htJVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVXDew(on root: SCNNode) {
        if root.childNode(withName: "htJVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVXStone(on root: SCNNode) {
        if root.childNode(withName: "htJVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVXBase(on root: SCNNode) {
        if root.childNode(withName: "htJVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
