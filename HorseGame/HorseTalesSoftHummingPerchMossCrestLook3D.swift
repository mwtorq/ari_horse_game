import SceneKit
import UIKit

/// Soft HT SoftHummingPerchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHummingPerchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRUBlooms(on: root)
        addDRUStems(on: root)
        addDRULeaves(on: root)
        addDRUBees(on: root)
        addDRUDew(on: root)
        addDRUGrass(on: root)
        addDRUButterfly(on: root)
        addDRUStone(on: root)
        addDRUSoil(on: root)
        addDRUCloth(on: root)
        addDRUBase(on: root)
        addDRUShadow(on: root)
        polishSoftHummingPerchMossCrestMaterials(on: root)
    }

    private static func addDRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHummingPerchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRUStems(on root: SCNNode) {
        if root.childNode(withName: "htDRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHummingPerchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHummingPerchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRUBees(on root: SCNNode) {
        if root.childNode(withName: "htDRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHummingPerchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRUDew(on root: SCNNode) {
        if root.childNode(withName: "htDRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHummingPerchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHummingPerchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHummingPerchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRUStone(on root: SCNNode) {
        if root.childNode(withName: "htDRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHummingPerchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHummingPerchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHummingPerchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRUBase(on root: SCNNode) {
        if root.childNode(withName: "htDRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHummingPerchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHummingPerchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHummingPerchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
