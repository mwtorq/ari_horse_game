import SceneKit
import UIKit

/// Soft HT SoftManureSieveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureSieveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYDBlooms(on: root)
        addGYDStems(on: root)
        addGYDLeaves(on: root)
        addGYDBees(on: root)
        addGYDDew(on: root)
        addGYDGrass(on: root)
        addGYDButterfly(on: root)
        addGYDStone(on: root)
        addGYDSoil(on: root)
        addGYDCloth(on: root)
        addGYDBase(on: root)
        addGYDShadow(on: root)
        polishSoftManureSieveBarnMossCrestMaterials(on: root)
    }

    private static func addGYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureSieveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYDStems(on root: SCNNode) {
        if root.childNode(withName: "htGYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureSieveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureSieveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYDBees(on root: SCNNode) {
        if root.childNode(withName: "htGYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureSieveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYDDew(on root: SCNNode) {
        if root.childNode(withName: "htGYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureSieveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureSieveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureSieveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYDStone(on root: SCNNode) {
        if root.childNode(withName: "htGYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureSieveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureSieveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureSieveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYDBase(on root: SCNNode) {
        if root.childNode(withName: "htGYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureSieveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureSieveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureSieveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
