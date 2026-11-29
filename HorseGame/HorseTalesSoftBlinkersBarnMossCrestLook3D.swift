import SceneKit
import UIKit

/// Soft HT SoftBlinkersBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlinkersBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKDBlooms(on: root)
        addGKDStems(on: root)
        addGKDLeaves(on: root)
        addGKDBees(on: root)
        addGKDDew(on: root)
        addGKDGrass(on: root)
        addGKDButterfly(on: root)
        addGKDStone(on: root)
        addGKDSoil(on: root)
        addGKDCloth(on: root)
        addGKDBase(on: root)
        addGKDShadow(on: root)
        polishSoftBlinkersBarnMossCrestMaterials(on: root)
    }

    private static func addGKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlinkersBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKDStems(on root: SCNNode) {
        if root.childNode(withName: "htGKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlinkersBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlinkersBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKDBees(on root: SCNNode) {
        if root.childNode(withName: "htGKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlinkersBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKDDew(on root: SCNNode) {
        if root.childNode(withName: "htGKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlinkersBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlinkersBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlinkersBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKDStone(on root: SCNNode) {
        if root.childNode(withName: "htGKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlinkersBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlinkersBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlinkersBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKDBase(on root: SCNNode) {
        if root.childNode(withName: "htGKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlinkersBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlinkersBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlinkersBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
