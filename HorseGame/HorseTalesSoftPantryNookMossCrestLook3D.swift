import SceneKit
import UIKit

/// Soft HT SoftPantryNookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPantryNookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARUBlooms(on: root)
        addARUStems(on: root)
        addARULeaves(on: root)
        addARUBees(on: root)
        addARUDew(on: root)
        addARUGrass(on: root)
        addARUButterfly(on: root)
        addARUStone(on: root)
        addARUSoil(on: root)
        addARUCloth(on: root)
        addARUBase(on: root)
        addARUShadow(on: root)
        polishSoftPantryNookMossCrestMaterials(on: root)
    }

    private static func addARUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPantryNookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARUStems(on root: SCNNode) {
        if root.childNode(withName: "htARUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPantryNookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARULeaves(on root: SCNNode) {
        if root.childNode(withName: "htARULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPantryNookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARUBees(on root: SCNNode) {
        if root.childNode(withName: "htARUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPantryNookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARUDew(on root: SCNNode) {
        if root.childNode(withName: "htARUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPantryNookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARUGrass(on root: SCNNode) {
        if root.childNode(withName: "htARUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPantryNookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPantryNookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARUStone(on root: SCNNode) {
        if root.childNode(withName: "htARUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPantryNookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARUSoil(on root: SCNNode) {
        if root.childNode(withName: "htARUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPantryNookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARUCloth(on root: SCNNode) {
        if root.childNode(withName: "htARUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPantryNookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARUBase(on root: SCNNode) {
        if root.childNode(withName: "htARUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPantryNookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARUShadow(on root: SCNNode) {
        if root.childNode(withName: "htARUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPantryNookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPantryNookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
