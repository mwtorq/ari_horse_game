import SceneKit
import UIKit

/// Soft HT SoftPositionerWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPositionerWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJUBlooms(on: root)
        addEJUStems(on: root)
        addEJULeaves(on: root)
        addEJUBees(on: root)
        addEJUDew(on: root)
        addEJUGrass(on: root)
        addEJUButterfly(on: root)
        addEJUStone(on: root)
        addEJUSoil(on: root)
        addEJUCloth(on: root)
        addEJUBase(on: root)
        addEJUShadow(on: root)
        polishSoftPositionerWeldMossCrestMaterials(on: root)
    }

    private static func addEJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPositionerWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJUStems(on root: SCNNode) {
        if root.childNode(withName: "htEJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPositionerWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPositionerWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJUBees(on root: SCNNode) {
        if root.childNode(withName: "htEJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPositionerWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJUDew(on root: SCNNode) {
        if root.childNode(withName: "htEJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPositionerWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPositionerWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPositionerWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJUStone(on root: SCNNode) {
        if root.childNode(withName: "htEJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPositionerWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPositionerWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPositionerWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJUBase(on root: SCNNode) {
        if root.childNode(withName: "htEJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPositionerWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPositionerWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPositionerWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
