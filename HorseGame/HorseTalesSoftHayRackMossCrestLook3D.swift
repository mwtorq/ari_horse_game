import SceneKit
import UIKit

/// Soft HT SoftHayRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUUBlooms(on: root)
        addAUUStems(on: root)
        addAUULeaves(on: root)
        addAUUBees(on: root)
        addAUUDew(on: root)
        addAUUGrass(on: root)
        addAUUButterfly(on: root)
        addAUUStone(on: root)
        addAUUSoil(on: root)
        addAUUCloth(on: root)
        addAUUBase(on: root)
        addAUUShadow(on: root)
        polishSoftHayRackMossCrestMaterials(on: root)
    }

    private static func addAUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUUStems(on root: SCNNode) {
        if root.childNode(withName: "htAUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUUBees(on root: SCNNode) {
        if root.childNode(withName: "htAUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUUDew(on root: SCNNode) {
        if root.childNode(withName: "htAUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUUStone(on root: SCNNode) {
        if root.childNode(withName: "htAUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUUBase(on root: SCNNode) {
        if root.childNode(withName: "htAUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
