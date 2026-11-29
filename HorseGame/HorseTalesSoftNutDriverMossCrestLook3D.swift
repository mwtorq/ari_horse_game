import SceneKit
import UIKit

/// Soft HT SoftNutDriverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNutDriverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVWBlooms(on: root)
        addCVWStems(on: root)
        addCVWLeaves(on: root)
        addCVWBees(on: root)
        addCVWDew(on: root)
        addCVWGrass(on: root)
        addCVWButterfly(on: root)
        addCVWStone(on: root)
        addCVWSoil(on: root)
        addCVWCloth(on: root)
        addCVWBase(on: root)
        addCVWShadow(on: root)
        polishSoftNutDriverMossCrestMaterials(on: root)
    }

    private static func addCVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNutDriverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVWStems(on root: SCNNode) {
        if root.childNode(withName: "htCVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNutDriverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNutDriverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVWBees(on root: SCNNode) {
        if root.childNode(withName: "htCVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNutDriverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVWDew(on root: SCNNode) {
        if root.childNode(withName: "htCVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNutDriverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNutDriverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNutDriverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVWStone(on root: SCNNode) {
        if root.childNode(withName: "htCVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNutDriverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNutDriverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNutDriverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVWBase(on root: SCNNode) {
        if root.childNode(withName: "htCVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNutDriverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNutDriverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNutDriverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
