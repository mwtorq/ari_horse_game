import SceneKit
import UIKit

/// Soft HT SoftNumberClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCUBlooms(on: root)
        addBCUStems(on: root)
        addBCULeaves(on: root)
        addBCUBees(on: root)
        addBCUDew(on: root)
        addBCUGrass(on: root)
        addBCUButterfly(on: root)
        addBCUStone(on: root)
        addBCUSoil(on: root)
        addBCUCloth(on: root)
        addBCUBase(on: root)
        addBCUShadow(on: root)
        polishSoftNumberClothMossCrestMaterials(on: root)
    }

    private static func addBCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCUStems(on root: SCNNode) {
        if root.childNode(withName: "htBCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCUBees(on root: SCNNode) {
        if root.childNode(withName: "htBCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCUDew(on root: SCNNode) {
        if root.childNode(withName: "htBCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCUStone(on root: SCNNode) {
        if root.childNode(withName: "htBCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCUBase(on root: SCNNode) {
        if root.childNode(withName: "htBCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
