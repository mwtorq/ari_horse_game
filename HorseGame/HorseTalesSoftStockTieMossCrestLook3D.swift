import SceneKit
import UIKit

/// Soft HT SoftStockTieMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStockTieMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEPBlooms(on: root)
        addBEPStems(on: root)
        addBEPLeaves(on: root)
        addBEPBees(on: root)
        addBEPDew(on: root)
        addBEPGrass(on: root)
        addBEPButterfly(on: root)
        addBEPStone(on: root)
        addBEPSoil(on: root)
        addBEPCloth(on: root)
        addBEPBase(on: root)
        addBEPShadow(on: root)
        polishSoftStockTieMossCrestMaterials(on: root)
    }

    private static func addBEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStockTieMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEPStems(on root: SCNNode) {
        if root.childNode(withName: "htBEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStockTieMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStockTieMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEPBees(on root: SCNNode) {
        if root.childNode(withName: "htBEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStockTieMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEPDew(on root: SCNNode) {
        if root.childNode(withName: "htBEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStockTieMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStockTieMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStockTieMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEPStone(on root: SCNNode) {
        if root.childNode(withName: "htBEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStockTieMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStockTieMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStockTieMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEPBase(on root: SCNNode) {
        if root.childNode(withName: "htBEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStockTieMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStockTieMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStockTieMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
