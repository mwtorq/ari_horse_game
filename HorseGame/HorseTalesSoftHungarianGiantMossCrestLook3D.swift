import SceneKit
import UIKit

/// Soft HT SoftHungarianGiantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHungarianGiantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQUBlooms(on: root)
        addBQUStems(on: root)
        addBQULeaves(on: root)
        addBQUBees(on: root)
        addBQUDew(on: root)
        addBQUGrass(on: root)
        addBQUButterfly(on: root)
        addBQUStone(on: root)
        addBQUSoil(on: root)
        addBQUCloth(on: root)
        addBQUBase(on: root)
        addBQUShadow(on: root)
        polishSoftHungarianGiantMossCrestMaterials(on: root)
    }

    private static func addBQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHungarianGiantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQUStems(on root: SCNNode) {
        if root.childNode(withName: "htBQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHungarianGiantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQULeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHungarianGiantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQUBees(on root: SCNNode) {
        if root.childNode(withName: "htBQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHungarianGiantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQUDew(on root: SCNNode) {
        if root.childNode(withName: "htBQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHungarianGiantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHungarianGiantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHungarianGiantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQUStone(on root: SCNNode) {
        if root.childNode(withName: "htBQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHungarianGiantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHungarianGiantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHungarianGiantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQUBase(on root: SCNNode) {
        if root.childNode(withName: "htBQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHungarianGiantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQUShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHungarianGiantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHungarianGiantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
