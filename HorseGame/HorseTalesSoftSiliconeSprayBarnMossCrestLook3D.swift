import SceneKit
import UIKit

/// Soft HT SoftSiliconeSprayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiliconeSprayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGDBlooms(on: root)
        addFGDStems(on: root)
        addFGDLeaves(on: root)
        addFGDBees(on: root)
        addFGDDew(on: root)
        addFGDGrass(on: root)
        addFGDButterfly(on: root)
        addFGDStone(on: root)
        addFGDSoil(on: root)
        addFGDCloth(on: root)
        addFGDBase(on: root)
        addFGDShadow(on: root)
        polishSoftSiliconeSprayBarnMossCrestMaterials(on: root)
    }

    private static func addFGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiliconeSprayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGDStems(on root: SCNNode) {
        if root.childNode(withName: "htFGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiliconeSprayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiliconeSprayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGDBees(on root: SCNNode) {
        if root.childNode(withName: "htFGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiliconeSprayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGDDew(on root: SCNNode) {
        if root.childNode(withName: "htFGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiliconeSprayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiliconeSprayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiliconeSprayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGDStone(on root: SCNNode) {
        if root.childNode(withName: "htFGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiliconeSprayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSiliconeSprayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSiliconeSprayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGDBase(on root: SCNNode) {
        if root.childNode(withName: "htFGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSiliconeSprayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSiliconeSprayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiliconeSprayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
