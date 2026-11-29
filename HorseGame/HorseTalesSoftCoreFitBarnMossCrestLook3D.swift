import SceneKit
import UIKit

/// Soft HT SoftCoreFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXUBlooms(on: root)
        addJXUStems(on: root)
        addJXULeaves(on: root)
        addJXUBees(on: root)
        addJXUDew(on: root)
        addJXUGrass(on: root)
        addJXUButterfly(on: root)
        addJXUStone(on: root)
        addJXUSoil(on: root)
        addJXUCloth(on: root)
        addJXUBase(on: root)
        addJXUShadow(on: root)
        polishSoftCoreFitBarnMossCrestMaterials(on: root)
    }

    private static func addJXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXUStems(on root: SCNNode) {
        if root.childNode(withName: "htJXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXUBees(on root: SCNNode) {
        if root.childNode(withName: "htJXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXUDew(on root: SCNNode) {
        if root.childNode(withName: "htJXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXUStone(on root: SCNNode) {
        if root.childNode(withName: "htJXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXUBase(on root: SCNNode) {
        if root.childNode(withName: "htJXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
