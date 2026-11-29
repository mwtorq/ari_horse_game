import SceneKit
import UIKit

/// Soft HT SoftSorrelRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSorrelRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHWBlooms(on: root)
        addAHWStems(on: root)
        addAHWLeaves(on: root)
        addAHWBees(on: root)
        addAHWDew(on: root)
        addAHWGrass(on: root)
        addAHWButterfly(on: root)
        addAHWStone(on: root)
        addAHWSoil(on: root)
        addAHWCloth(on: root)
        addAHWBase(on: root)
        addAHWShadow(on: root)
        polishSoftSorrelRowMossCrestMaterials(on: root)
    }

    private static func addAHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSorrelRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHWStems(on root: SCNNode) {
        if root.childNode(withName: "htAHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSorrelRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSorrelRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHWBees(on root: SCNNode) {
        if root.childNode(withName: "htAHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSorrelRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHWDew(on root: SCNNode) {
        if root.childNode(withName: "htAHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSorrelRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSorrelRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSorrelRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHWStone(on root: SCNNode) {
        if root.childNode(withName: "htAHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSorrelRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSorrelRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSorrelRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHWBase(on root: SCNNode) {
        if root.childNode(withName: "htAHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSorrelRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSorrelRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSorrelRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
