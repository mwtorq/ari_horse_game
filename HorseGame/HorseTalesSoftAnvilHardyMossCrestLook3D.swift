import SceneKit
import UIKit

/// Soft HT SoftAnvilHardyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnvilHardyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYDBlooms(on: root)
        addEYDStems(on: root)
        addEYDLeaves(on: root)
        addEYDBees(on: root)
        addEYDDew(on: root)
        addEYDGrass(on: root)
        addEYDButterfly(on: root)
        addEYDStone(on: root)
        addEYDSoil(on: root)
        addEYDCloth(on: root)
        addEYDBase(on: root)
        addEYDShadow(on: root)
        polishSoftAnvilHardyMossCrestMaterials(on: root)
    }

    private static func addEYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnvilHardyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYDStems(on root: SCNNode) {
        if root.childNode(withName: "htEYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnvilHardyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnvilHardyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYDBees(on root: SCNNode) {
        if root.childNode(withName: "htEYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnvilHardyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYDDew(on root: SCNNode) {
        if root.childNode(withName: "htEYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnvilHardyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnvilHardyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnvilHardyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYDStone(on root: SCNNode) {
        if root.childNode(withName: "htEYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnvilHardyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnvilHardyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnvilHardyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYDBase(on root: SCNNode) {
        if root.childNode(withName: "htEYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnvilHardyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnvilHardyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnvilHardyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
