import SceneKit
import UIKit

/// Soft HT SoftLipFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLIBlooms(on: root)
        addKLIStems(on: root)
        addKLILeaves(on: root)
        addKLIBees(on: root)
        addKLIDew(on: root)
        addKLIGrass(on: root)
        addKLIButterfly(on: root)
        addKLIStone(on: root)
        addKLISoil(on: root)
        addKLICloth(on: root)
        addKLIBase(on: root)
        addKLIShadow(on: root)
        polishSoftLipFitBarnMossCrestMaterials(on: root)
    }

    private static func addKLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLIStems(on root: SCNNode) {
        if root.childNode(withName: "htKLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLIBees(on root: SCNNode) {
        if root.childNode(withName: "htKLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLIDew(on root: SCNNode) {
        if root.childNode(withName: "htKLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLIStone(on root: SCNNode) {
        if root.childNode(withName: "htKLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLISoil(on root: SCNNode) {
        if root.childNode(withName: "htKLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLICloth(on root: SCNNode) {
        if root.childNode(withName: "htKLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLIBase(on root: SCNNode) {
        if root.childNode(withName: "htKLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
