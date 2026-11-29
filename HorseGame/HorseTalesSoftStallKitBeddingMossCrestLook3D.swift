import SceneKit
import UIKit

/// Soft HT SoftStallKitBeddingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitBeddingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJDBlooms(on: root)
        addHJDStems(on: root)
        addHJDLeaves(on: root)
        addHJDBees(on: root)
        addHJDDew(on: root)
        addHJDGrass(on: root)
        addHJDButterfly(on: root)
        addHJDStone(on: root)
        addHJDSoil(on: root)
        addHJDCloth(on: root)
        addHJDBase(on: root)
        addHJDShadow(on: root)
        polishSoftStallKitBeddingMossCrestMaterials(on: root)
    }

    private static func addHJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitBeddingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJDStems(on root: SCNNode) {
        if root.childNode(withName: "htHJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitBeddingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitBeddingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJDBees(on root: SCNNode) {
        if root.childNode(withName: "htHJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitBeddingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJDDew(on root: SCNNode) {
        if root.childNode(withName: "htHJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitBeddingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitBeddingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitBeddingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJDStone(on root: SCNNode) {
        if root.childNode(withName: "htHJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitBeddingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitBeddingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitBeddingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJDBase(on root: SCNNode) {
        if root.childNode(withName: "htHJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitBeddingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStallKitBeddingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitBeddingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
