import SceneKit
import UIKit

/// Soft HT SoftLaundryHamperBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaundryHamperBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGDBlooms(on: root)
        addGGDStems(on: root)
        addGGDLeaves(on: root)
        addGGDBees(on: root)
        addGGDDew(on: root)
        addGGDGrass(on: root)
        addGGDButterfly(on: root)
        addGGDStone(on: root)
        addGGDSoil(on: root)
        addGGDCloth(on: root)
        addGGDBase(on: root)
        addGGDShadow(on: root)
        polishSoftLaundryHamperBarnMossCrestMaterials(on: root)
    }

    private static func addGGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaundryHamperBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGDStems(on root: SCNNode) {
        if root.childNode(withName: "htGGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaundryHamperBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaundryHamperBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGDBees(on root: SCNNode) {
        if root.childNode(withName: "htGGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaundryHamperBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGDDew(on root: SCNNode) {
        if root.childNode(withName: "htGGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaundryHamperBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaundryHamperBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaundryHamperBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGDStone(on root: SCNNode) {
        if root.childNode(withName: "htGGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaundryHamperBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryHamperBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryHamperBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGDBase(on root: SCNNode) {
        if root.childNode(withName: "htGGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryHamperBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryHamperBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaundryHamperBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
