import SceneKit
import UIKit

/// Soft HT SoftStableBrickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBrickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRDBlooms(on: root)
        addGRDStems(on: root)
        addGRDLeaves(on: root)
        addGRDBees(on: root)
        addGRDDew(on: root)
        addGRDGrass(on: root)
        addGRDButterfly(on: root)
        addGRDStone(on: root)
        addGRDSoil(on: root)
        addGRDCloth(on: root)
        addGRDBase(on: root)
        addGRDShadow(on: root)
        polishSoftStableBrickMossCrestMaterials(on: root)
    }

    private static func addGRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBrickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRDStems(on root: SCNNode) {
        if root.childNode(withName: "htGRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBrickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBrickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRDBees(on root: SCNNode) {
        if root.childNode(withName: "htGRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBrickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRDDew(on root: SCNNode) {
        if root.childNode(withName: "htGRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBrickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBrickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBrickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRDStone(on root: SCNNode) {
        if root.childNode(withName: "htGRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBrickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableBrickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableBrickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRDBase(on root: SCNNode) {
        if root.childNode(withName: "htGRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableBrickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableBrickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBrickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
