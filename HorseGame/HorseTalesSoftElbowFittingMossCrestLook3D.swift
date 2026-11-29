import SceneKit
import UIKit

/// Soft HT SoftElbowFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElbowFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSIBlooms(on: root)
        addCSIStems(on: root)
        addCSILeaves(on: root)
        addCSIBees(on: root)
        addCSIDew(on: root)
        addCSIGrass(on: root)
        addCSIButterfly(on: root)
        addCSIStone(on: root)
        addCSISoil(on: root)
        addCSICloth(on: root)
        addCSIBase(on: root)
        addCSIShadow(on: root)
        polishSoftElbowFittingMossCrestMaterials(on: root)
    }

    private static func addCSIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softElbowFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSIStems(on root: SCNNode) {
        if root.childNode(withName: "htCSIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softElbowFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softElbowFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSIBees(on root: SCNNode) {
        if root.childNode(withName: "htCSIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softElbowFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSIDew(on root: SCNNode) {
        if root.childNode(withName: "htCSIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softElbowFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softElbowFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softElbowFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSIStone(on root: SCNNode) {
        if root.childNode(withName: "htCSIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softElbowFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSISoil(on root: SCNNode) {
        if root.childNode(withName: "htCSISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElbowFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSICloth(on root: SCNNode) {
        if root.childNode(withName: "htCSICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElbowFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSIBase(on root: SCNNode) {
        if root.childNode(withName: "htCSIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElbowFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softElbowFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElbowFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
