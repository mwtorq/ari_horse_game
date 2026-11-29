import SceneKit
import UIKit

/// Soft HT SoftDashLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDashLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDasBlooms(on: root)
        addDasStems(on: root)
        addDasLeaves(on: root)
        addDasBees(on: root)
        addDasDew(on: root)
        addDasGrass(on: root)
        addDasButterfly(on: root)
        addDasStone(on: root)
        addDasSoil(on: root)
        addDasCloth(on: root)
        addDasBase(on: root)
        addDasShadow(on: root)
        polishSoftDashLichenCrestMaterials(on: root)
    }

    private static func addDasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDashLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDasStems(on root: SCNNode) {
        if root.childNode(withName: "htDasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDashLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDashLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDasBees(on root: SCNNode) {
        if root.childNode(withName: "htDasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDashLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDasDew(on root: SCNNode) {
        if root.childNode(withName: "htDasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDashLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDasGrass(on root: SCNNode) {
        if root.childNode(withName: "htDasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDashLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDashLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDasStone(on root: SCNNode) {
        if root.childNode(withName: "htDasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDashLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDasSoil(on root: SCNNode) {
        if root.childNode(withName: "htDasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDashLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDasCloth(on root: SCNNode) {
        if root.childNode(withName: "htDasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDashLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDasBase(on root: SCNNode) {
        if root.childNode(withName: "htDasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDashLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDasShadow(on root: SCNNode) {
        if root.childNode(withName: "htDasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDasShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDashLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDashLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
