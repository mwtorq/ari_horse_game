import SceneKit
import UIKit

/// Soft HT SoftFrenchMondainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrenchMondainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQDBlooms(on: root)
        addBQDStems(on: root)
        addBQDLeaves(on: root)
        addBQDBees(on: root)
        addBQDDew(on: root)
        addBQDGrass(on: root)
        addBQDButterfly(on: root)
        addBQDStone(on: root)
        addBQDSoil(on: root)
        addBQDCloth(on: root)
        addBQDBase(on: root)
        addBQDShadow(on: root)
        polishSoftFrenchMondainMossCrestMaterials(on: root)
    }

    private static func addBQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrenchMondainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQDStems(on root: SCNNode) {
        if root.childNode(withName: "htBQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrenchMondainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrenchMondainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQDBees(on root: SCNNode) {
        if root.childNode(withName: "htBQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrenchMondainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQDDew(on root: SCNNode) {
        if root.childNode(withName: "htBQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrenchMondainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrenchMondainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrenchMondainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQDStone(on root: SCNNode) {
        if root.childNode(withName: "htBQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrenchMondainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrenchMondainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrenchMondainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQDBase(on root: SCNNode) {
        if root.childNode(withName: "htBQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrenchMondainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrenchMondainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrenchMondainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
