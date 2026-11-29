import SceneKit
import UIKit

/// Soft HT SoftStickyRiceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickyRiceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFCBlooms(on: root)
        addAFCStems(on: root)
        addAFCLeaves(on: root)
        addAFCBees(on: root)
        addAFCDew(on: root)
        addAFCGrass(on: root)
        addAFCButterfly(on: root)
        addAFCStone(on: root)
        addAFCSoil(on: root)
        addAFCCloth(on: root)
        addAFCBase(on: root)
        addAFCShadow(on: root)
        polishSoftStickyRiceRowMossCrestMaterials(on: root)
    }

    private static func addAFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickyRiceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFCStems(on root: SCNNode) {
        if root.childNode(withName: "htAFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickyRiceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickyRiceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFCBees(on root: SCNNode) {
        if root.childNode(withName: "htAFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickyRiceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFCDew(on root: SCNNode) {
        if root.childNode(withName: "htAFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickyRiceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickyRiceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickyRiceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFCStone(on root: SCNNode) {
        if root.childNode(withName: "htAFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickyRiceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyRiceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyRiceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFCBase(on root: SCNNode) {
        if root.childNode(withName: "htAFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyRiceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStickyRiceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickyRiceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
