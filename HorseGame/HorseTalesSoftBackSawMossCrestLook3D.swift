import SceneKit
import UIKit

/// Soft HT SoftBackSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCUBlooms(on: root)
        addDCUStems(on: root)
        addDCULeaves(on: root)
        addDCUBees(on: root)
        addDCUDew(on: root)
        addDCUGrass(on: root)
        addDCUButterfly(on: root)
        addDCUStone(on: root)
        addDCUSoil(on: root)
        addDCUCloth(on: root)
        addDCUBase(on: root)
        addDCUShadow(on: root)
        polishSoftBackSawMossCrestMaterials(on: root)
    }

    private static func addDCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCUStems(on root: SCNNode) {
        if root.childNode(withName: "htDCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCUBees(on root: SCNNode) {
        if root.childNode(withName: "htDCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCUDew(on root: SCNNode) {
        if root.childNode(withName: "htDCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCUStone(on root: SCNNode) {
        if root.childNode(withName: "htDCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBackSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBackSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCUBase(on root: SCNNode) {
        if root.childNode(withName: "htDCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBackSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBackSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
