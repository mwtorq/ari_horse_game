import SceneKit
import UIKit

/// Soft HT SoftRosetteDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISDBlooms(on: root)
        addISDStems(on: root)
        addISDLeaves(on: root)
        addISDBees(on: root)
        addISDDew(on: root)
        addISDGrass(on: root)
        addISDButterfly(on: root)
        addISDStone(on: root)
        addISDSoil(on: root)
        addISDCloth(on: root)
        addISDBase(on: root)
        addISDShadow(on: root)
        polishSoftRosetteDryBarnMossCrestMaterials(on: root)
    }

    private static func addISDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISDStems(on root: SCNNode) {
        if root.childNode(withName: "htISDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISDBees(on root: SCNNode) {
        if root.childNode(withName: "htISDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISDDew(on root: SCNNode) {
        if root.childNode(withName: "htISDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISDGrass(on root: SCNNode) {
        if root.childNode(withName: "htISDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISDStone(on root: SCNNode) {
        if root.childNode(withName: "htISDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISDSoil(on root: SCNNode) {
        if root.childNode(withName: "htISDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISDCloth(on root: SCNNode) {
        if root.childNode(withName: "htISDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISDBase(on root: SCNNode) {
        if root.childNode(withName: "htISDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISDShadow(on root: SCNNode) {
        if root.childNode(withName: "htISDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
