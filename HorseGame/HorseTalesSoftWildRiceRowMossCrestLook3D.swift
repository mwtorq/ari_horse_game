import SceneKit
import UIKit

/// Soft HT SoftWildRiceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildRiceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEXBlooms(on: root)
        addAEXStems(on: root)
        addAEXLeaves(on: root)
        addAEXBees(on: root)
        addAEXDew(on: root)
        addAEXGrass(on: root)
        addAEXButterfly(on: root)
        addAEXStone(on: root)
        addAEXSoil(on: root)
        addAEXCloth(on: root)
        addAEXBase(on: root)
        addAEXShadow(on: root)
        polishSoftWildRiceRowMossCrestMaterials(on: root)
    }

    private static func addAEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildRiceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEXStems(on root: SCNNode) {
        if root.childNode(withName: "htAEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildRiceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildRiceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEXBees(on root: SCNNode) {
        if root.childNode(withName: "htAEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildRiceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEXDew(on root: SCNNode) {
        if root.childNode(withName: "htAEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildRiceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildRiceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildRiceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEXStone(on root: SCNNode) {
        if root.childNode(withName: "htAEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildRiceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWildRiceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWildRiceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEXBase(on root: SCNNode) {
        if root.childNode(withName: "htAEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWildRiceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWildRiceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildRiceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
