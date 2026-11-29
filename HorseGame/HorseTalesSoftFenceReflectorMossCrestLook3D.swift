import SceneKit
import UIKit

/// Soft HT SoftFenceReflectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceReflectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWDBlooms(on: root)
        addGWDStems(on: root)
        addGWDLeaves(on: root)
        addGWDBees(on: root)
        addGWDDew(on: root)
        addGWDGrass(on: root)
        addGWDButterfly(on: root)
        addGWDStone(on: root)
        addGWDSoil(on: root)
        addGWDCloth(on: root)
        addGWDBase(on: root)
        addGWDShadow(on: root)
        polishSoftFenceReflectorMossCrestMaterials(on: root)
    }

    private static func addGWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceReflectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWDStems(on root: SCNNode) {
        if root.childNode(withName: "htGWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceReflectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceReflectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWDBees(on root: SCNNode) {
        if root.childNode(withName: "htGWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceReflectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWDDew(on root: SCNNode) {
        if root.childNode(withName: "htGWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceReflectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceReflectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceReflectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWDStone(on root: SCNNode) {
        if root.childNode(withName: "htGWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceReflectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceReflectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceReflectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWDBase(on root: SCNNode) {
        if root.childNode(withName: "htGWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceReflectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceReflectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceReflectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
