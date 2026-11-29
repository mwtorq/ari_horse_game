import SceneKit
import UIKit

/// Soft HT SoftLaurelFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJECBlooms(on: root)
        addJECStems(on: root)
        addJECLeaves(on: root)
        addJECBees(on: root)
        addJECDew(on: root)
        addJECGrass(on: root)
        addJECButterfly(on: root)
        addJECStone(on: root)
        addJECSoil(on: root)
        addJECCloth(on: root)
        addJECBase(on: root)
        addJECShadow(on: root)
        polishSoftLaurelFitBarnMossCrestMaterials(on: root)
    }

    private static func addJECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJECStems(on root: SCNNode) {
        if root.childNode(withName: "htJECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJECBees(on root: SCNNode) {
        if root.childNode(withName: "htJECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJECDew(on root: SCNNode) {
        if root.childNode(withName: "htJECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJECGrass(on root: SCNNode) {
        if root.childNode(withName: "htJECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJECStone(on root: SCNNode) {
        if root.childNode(withName: "htJECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJECSoil(on root: SCNNode) {
        if root.childNode(withName: "htJECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJECCloth(on root: SCNNode) {
        if root.childNode(withName: "htJECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJECBase(on root: SCNNode) {
        if root.childNode(withName: "htJECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJECShadow(on root: SCNNode) {
        if root.childNode(withName: "htJECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJECShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
