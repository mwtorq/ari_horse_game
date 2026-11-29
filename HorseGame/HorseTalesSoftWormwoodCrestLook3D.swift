import SceneKit
import UIKit

/// Soft HT SoftWormwoodCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWormwoodCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWosBlooms(on: root)
        addWosStems(on: root)
        addWosLeaves(on: root)
        addWosBees(on: root)
        addWosDew(on: root)
        addWosGrass(on: root)
        addWosButterfly(on: root)
        addWosStone(on: root)
        addWosSoil(on: root)
        addWosCloth(on: root)
        addWosBase(on: root)
        addWosShadow(on: root)
        polishSoftWormwoodCrestMaterials(on: root)
    }

    private static func addWosBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWosBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWormwoodCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWosStems(on root: SCNNode) {
        if root.childNode(withName: "htWosStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWormwoodCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWosLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWosLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWormwoodCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWosBees(on root: SCNNode) {
        if root.childNode(withName: "htWosBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWormwoodCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWosDew(on root: SCNNode) {
        if root.childNode(withName: "htWosDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWormwoodCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWosGrass(on root: SCNNode) {
        if root.childNode(withName: "htWosGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWormwoodCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWosButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWosButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWormwoodCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWosStone(on root: SCNNode) {
        if root.childNode(withName: "htWosStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWormwoodCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWosSoil(on root: SCNNode) {
        if root.childNode(withName: "htWosSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWormwoodCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWosCloth(on root: SCNNode) {
        if root.childNode(withName: "htWosCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWormwoodCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWosBase(on root: SCNNode) {
        if root.childNode(withName: "htWosBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWormwoodCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWosShadow(on root: SCNNode) {
        if root.childNode(withName: "htWosShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWosShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWormwoodCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWormwoodCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
