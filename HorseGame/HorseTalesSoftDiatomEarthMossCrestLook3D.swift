import SceneKit
import UIKit

/// Soft HT SoftDiatomEarthMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiatomEarthMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRDBlooms(on: root)
        addDRDStems(on: root)
        addDRDLeaves(on: root)
        addDRDBees(on: root)
        addDRDDew(on: root)
        addDRDGrass(on: root)
        addDRDButterfly(on: root)
        addDRDStone(on: root)
        addDRDSoil(on: root)
        addDRDCloth(on: root)
        addDRDBase(on: root)
        addDRDShadow(on: root)
        polishSoftDiatomEarthMossCrestMaterials(on: root)
    }

    private static func addDRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiatomEarthMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRDStems(on root: SCNNode) {
        if root.childNode(withName: "htDRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiatomEarthMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiatomEarthMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRDBees(on root: SCNNode) {
        if root.childNode(withName: "htDRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiatomEarthMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRDDew(on root: SCNNode) {
        if root.childNode(withName: "htDRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiatomEarthMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiatomEarthMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiatomEarthMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRDStone(on root: SCNNode) {
        if root.childNode(withName: "htDRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiatomEarthMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiatomEarthMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiatomEarthMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRDBase(on root: SCNNode) {
        if root.childNode(withName: "htDRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiatomEarthMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiatomEarthMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiatomEarthMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
