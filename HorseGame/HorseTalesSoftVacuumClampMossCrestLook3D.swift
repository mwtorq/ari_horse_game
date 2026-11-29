import SceneKit
import UIKit

/// Soft HT SoftVacuumClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVacuumClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUZBlooms(on: root)
        addCUZStems(on: root)
        addCUZLeaves(on: root)
        addCUZBees(on: root)
        addCUZDew(on: root)
        addCUZGrass(on: root)
        addCUZButterfly(on: root)
        addCUZStone(on: root)
        addCUZSoil(on: root)
        addCUZCloth(on: root)
        addCUZBase(on: root)
        addCUZShadow(on: root)
        polishSoftVacuumClampMossCrestMaterials(on: root)
    }

    private static func addCUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVacuumClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUZStems(on root: SCNNode) {
        if root.childNode(withName: "htCUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVacuumClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVacuumClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUZBees(on root: SCNNode) {
        if root.childNode(withName: "htCUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVacuumClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUZDew(on root: SCNNode) {
        if root.childNode(withName: "htCUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVacuumClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVacuumClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVacuumClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUZStone(on root: SCNNode) {
        if root.childNode(withName: "htCUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVacuumClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVacuumClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVacuumClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUZBase(on root: SCNNode) {
        if root.childNode(withName: "htCUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVacuumClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVacuumClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVacuumClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
