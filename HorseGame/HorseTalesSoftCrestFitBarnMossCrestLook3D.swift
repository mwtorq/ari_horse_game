import SceneKit
import UIKit

/// Soft HT SoftCrestFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVIBlooms(on: root)
        addJVIStems(on: root)
        addJVILeaves(on: root)
        addJVIBees(on: root)
        addJVIDew(on: root)
        addJVIGrass(on: root)
        addJVIButterfly(on: root)
        addJVIStone(on: root)
        addJVISoil(on: root)
        addJVICloth(on: root)
        addJVIBase(on: root)
        addJVIShadow(on: root)
        polishSoftCrestFitBarnMossCrestMaterials(on: root)
    }

    private static func addJVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVIStems(on root: SCNNode) {
        if root.childNode(withName: "htJVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVIBees(on root: SCNNode) {
        if root.childNode(withName: "htJVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVIDew(on root: SCNNode) {
        if root.childNode(withName: "htJVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVIStone(on root: SCNNode) {
        if root.childNode(withName: "htJVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVISoil(on root: SCNNode) {
        if root.childNode(withName: "htJVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVICloth(on root: SCNNode) {
        if root.childNode(withName: "htJVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVIBase(on root: SCNNode) {
        if root.childNode(withName: "htJVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
