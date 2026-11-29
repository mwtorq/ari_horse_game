import SceneKit
import UIKit

/// Soft HT SoftPostDriverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPostDriverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCODBlooms(on: root)
        addCODStems(on: root)
        addCODLeaves(on: root)
        addCODBees(on: root)
        addCODDew(on: root)
        addCODGrass(on: root)
        addCODButterfly(on: root)
        addCODStone(on: root)
        addCODSoil(on: root)
        addCODCloth(on: root)
        addCODBase(on: root)
        addCODShadow(on: root)
        polishSoftPostDriverMossCrestMaterials(on: root)
    }

    private static func addCODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPostDriverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCODStems(on root: SCNNode) {
        if root.childNode(withName: "htCODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPostDriverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPostDriverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCODBees(on root: SCNNode) {
        if root.childNode(withName: "htCODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPostDriverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCODDew(on root: SCNNode) {
        if root.childNode(withName: "htCODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPostDriverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCODGrass(on root: SCNNode) {
        if root.childNode(withName: "htCODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPostDriverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPostDriverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCODStone(on root: SCNNode) {
        if root.childNode(withName: "htCODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPostDriverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCODSoil(on root: SCNNode) {
        if root.childNode(withName: "htCODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPostDriverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCODCloth(on root: SCNNode) {
        if root.childNode(withName: "htCODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPostDriverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCODBase(on root: SCNNode) {
        if root.childNode(withName: "htCODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPostDriverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCODShadow(on root: SCNNode) {
        if root.childNode(withName: "htCODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCODShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPostDriverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPostDriverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
