import SceneKit
import UIKit

/// Soft HT SoftCrownBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGDBlooms(on: root)
        addJGDStems(on: root)
        addJGDLeaves(on: root)
        addJGDBees(on: root)
        addJGDDew(on: root)
        addJGDGrass(on: root)
        addJGDButterfly(on: root)
        addJGDStone(on: root)
        addJGDSoil(on: root)
        addJGDCloth(on: root)
        addJGDBase(on: root)
        addJGDShadow(on: root)
        polishSoftCrownBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGDStems(on root: SCNNode) {
        if root.childNode(withName: "htJGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGDBees(on root: SCNNode) {
        if root.childNode(withName: "htJGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGDDew(on root: SCNNode) {
        if root.childNode(withName: "htJGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGDStone(on root: SCNNode) {
        if root.childNode(withName: "htJGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGDBase(on root: SCNNode) {
        if root.childNode(withName: "htJGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
