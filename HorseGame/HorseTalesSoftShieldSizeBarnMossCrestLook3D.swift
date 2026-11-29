import SceneKit
import UIKit

/// Soft HT SoftShieldSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPDBlooms(on: root)
        addJPDStems(on: root)
        addJPDLeaves(on: root)
        addJPDBees(on: root)
        addJPDDew(on: root)
        addJPDGrass(on: root)
        addJPDButterfly(on: root)
        addJPDStone(on: root)
        addJPDSoil(on: root)
        addJPDCloth(on: root)
        addJPDBase(on: root)
        addJPDShadow(on: root)
        polishSoftShieldSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPDStems(on root: SCNNode) {
        if root.childNode(withName: "htJPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPDBees(on root: SCNNode) {
        if root.childNode(withName: "htJPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPDDew(on root: SCNNode) {
        if root.childNode(withName: "htJPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPDStone(on root: SCNNode) {
        if root.childNode(withName: "htJPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPDBase(on root: SCNNode) {
        if root.childNode(withName: "htJPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
