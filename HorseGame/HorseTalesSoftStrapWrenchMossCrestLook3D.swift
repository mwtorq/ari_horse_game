import SceneKit
import UIKit

/// Soft HT SoftStrapWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWDBlooms(on: root)
        addCWDStems(on: root)
        addCWDLeaves(on: root)
        addCWDBees(on: root)
        addCWDDew(on: root)
        addCWDGrass(on: root)
        addCWDButterfly(on: root)
        addCWDStone(on: root)
        addCWDSoil(on: root)
        addCWDCloth(on: root)
        addCWDBase(on: root)
        addCWDShadow(on: root)
        polishSoftStrapWrenchMossCrestMaterials(on: root)
    }

    private static func addCWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWDStems(on root: SCNNode) {
        if root.childNode(withName: "htCWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWDBees(on root: SCNNode) {
        if root.childNode(withName: "htCWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWDDew(on root: SCNNode) {
        if root.childNode(withName: "htCWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWDStone(on root: SCNNode) {
        if root.childNode(withName: "htCWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWDBase(on root: SCNNode) {
        if root.childNode(withName: "htCWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
