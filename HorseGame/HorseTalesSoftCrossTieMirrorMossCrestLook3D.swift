import SceneKit
import UIKit

/// Soft HT SoftCrossTieMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDDBlooms(on: root)
        addHDDStems(on: root)
        addHDDLeaves(on: root)
        addHDDBees(on: root)
        addHDDDew(on: root)
        addHDDGrass(on: root)
        addHDDButterfly(on: root)
        addHDDStone(on: root)
        addHDDSoil(on: root)
        addHDDCloth(on: root)
        addHDDBase(on: root)
        addHDDShadow(on: root)
        polishSoftCrossTieMirrorMossCrestMaterials(on: root)
    }

    private static func addHDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDDStems(on root: SCNNode) {
        if root.childNode(withName: "htHDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDDBees(on root: SCNNode) {
        if root.childNode(withName: "htHDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDDDew(on root: SCNNode) {
        if root.childNode(withName: "htHDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDDStone(on root: SCNNode) {
        if root.childNode(withName: "htHDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDDBase(on root: SCNNode) {
        if root.childNode(withName: "htHDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
