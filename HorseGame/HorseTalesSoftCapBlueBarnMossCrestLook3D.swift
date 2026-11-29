import SceneKit
import UIKit

/// Soft HT SoftCapBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWDBlooms(on: root)
        addJWDStems(on: root)
        addJWDLeaves(on: root)
        addJWDBees(on: root)
        addJWDDew(on: root)
        addJWDGrass(on: root)
        addJWDButterfly(on: root)
        addJWDStone(on: root)
        addJWDSoil(on: root)
        addJWDCloth(on: root)
        addJWDBase(on: root)
        addJWDShadow(on: root)
        polishSoftCapBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWDStems(on root: SCNNode) {
        if root.childNode(withName: "htJWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWDBees(on root: SCNNode) {
        if root.childNode(withName: "htJWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWDDew(on root: SCNNode) {
        if root.childNode(withName: "htJWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWDStone(on root: SCNNode) {
        if root.childNode(withName: "htJWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWDBase(on root: SCNNode) {
        if root.childNode(withName: "htJWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCapBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
