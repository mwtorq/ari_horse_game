import SceneKit
import UIKit

/// Soft HT SoftRollingCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollingCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYDBlooms(on: root)
        addCYDStems(on: root)
        addCYDLeaves(on: root)
        addCYDBees(on: root)
        addCYDDew(on: root)
        addCYDGrass(on: root)
        addCYDButterfly(on: root)
        addCYDStone(on: root)
        addCYDSoil(on: root)
        addCYDCloth(on: root)
        addCYDBase(on: root)
        addCYDShadow(on: root)
        polishSoftRollingCartMossCrestMaterials(on: root)
    }

    private static func addCYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollingCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYDStems(on root: SCNNode) {
        if root.childNode(withName: "htCYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollingCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollingCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYDBees(on root: SCNNode) {
        if root.childNode(withName: "htCYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollingCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYDDew(on root: SCNNode) {
        if root.childNode(withName: "htCYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollingCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollingCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollingCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYDStone(on root: SCNNode) {
        if root.childNode(withName: "htCYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollingCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollingCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollingCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYDBase(on root: SCNNode) {
        if root.childNode(withName: "htCYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollingCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollingCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollingCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
