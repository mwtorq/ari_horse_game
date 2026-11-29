import SceneKit
import UIKit

/// Soft HT SoftJodhpurBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJodhpurBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLDBlooms(on: root)
        addFLDStems(on: root)
        addFLDLeaves(on: root)
        addFLDBees(on: root)
        addFLDDew(on: root)
        addFLDGrass(on: root)
        addFLDButterfly(on: root)
        addFLDStone(on: root)
        addFLDSoil(on: root)
        addFLDCloth(on: root)
        addFLDBase(on: root)
        addFLDShadow(on: root)
        polishSoftJodhpurBarnMossCrestMaterials(on: root)
    }

    private static func addFLDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJodhpurBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLDStems(on root: SCNNode) {
        if root.childNode(withName: "htFLDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJodhpurBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJodhpurBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLDBees(on root: SCNNode) {
        if root.childNode(withName: "htFLDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJodhpurBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLDDew(on root: SCNNode) {
        if root.childNode(withName: "htFLDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJodhpurBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJodhpurBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJodhpurBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLDStone(on root: SCNNode) {
        if root.childNode(withName: "htFLDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJodhpurBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJodhpurBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJodhpurBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLDBase(on root: SCNNode) {
        if root.childNode(withName: "htFLDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJodhpurBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJodhpurBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJodhpurBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
