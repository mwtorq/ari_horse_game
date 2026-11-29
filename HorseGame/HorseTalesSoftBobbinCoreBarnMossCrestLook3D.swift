import SceneKit
import UIKit

/// Soft HT SoftBobbinCoreBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinCoreBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEIBlooms(on: root)
        addKEIStems(on: root)
        addKEILeaves(on: root)
        addKEIBees(on: root)
        addKEIDew(on: root)
        addKEIGrass(on: root)
        addKEIButterfly(on: root)
        addKEIStone(on: root)
        addKEISoil(on: root)
        addKEICloth(on: root)
        addKEIBase(on: root)
        addKEIShadow(on: root)
        polishSoftBobbinCoreBarnMossCrestMaterials(on: root)
    }

    private static func addKEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinCoreBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEIStems(on root: SCNNode) {
        if root.childNode(withName: "htKEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinCoreBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinCoreBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEIBees(on root: SCNNode) {
        if root.childNode(withName: "htKEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinCoreBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEIDew(on root: SCNNode) {
        if root.childNode(withName: "htKEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinCoreBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinCoreBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinCoreBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEIStone(on root: SCNNode) {
        if root.childNode(withName: "htKEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinCoreBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEISoil(on root: SCNNode) {
        if root.childNode(withName: "htKEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinCoreBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEICloth(on root: SCNNode) {
        if root.childNode(withName: "htKEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinCoreBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEIBase(on root: SCNNode) {
        if root.childNode(withName: "htKEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinCoreBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinCoreBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinCoreBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
