import SceneKit
import UIKit

/// Soft HT SoftWinterRyeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterRyeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEPBlooms(on: root)
        addAEPStems(on: root)
        addAEPLeaves(on: root)
        addAEPBees(on: root)
        addAEPDew(on: root)
        addAEPGrass(on: root)
        addAEPButterfly(on: root)
        addAEPStone(on: root)
        addAEPSoil(on: root)
        addAEPCloth(on: root)
        addAEPBase(on: root)
        addAEPShadow(on: root)
        polishSoftWinterRyeRowMossCrestMaterials(on: root)
    }

    private static func addAEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterRyeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEPStems(on root: SCNNode) {
        if root.childNode(withName: "htAEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterRyeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterRyeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEPBees(on root: SCNNode) {
        if root.childNode(withName: "htAEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterRyeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEPDew(on root: SCNNode) {
        if root.childNode(withName: "htAEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterRyeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterRyeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterRyeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEPStone(on root: SCNNode) {
        if root.childNode(withName: "htAEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterRyeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRyeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRyeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEPBase(on root: SCNNode) {
        if root.childNode(withName: "htAEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRyeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterRyeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterRyeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
