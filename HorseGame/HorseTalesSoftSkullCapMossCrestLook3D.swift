import SceneKit
import UIKit

/// Soft HT SoftSkullCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkullCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEUBlooms(on: root)
        addBEUStems(on: root)
        addBEULeaves(on: root)
        addBEUBees(on: root)
        addBEUDew(on: root)
        addBEUGrass(on: root)
        addBEUButterfly(on: root)
        addBEUStone(on: root)
        addBEUSoil(on: root)
        addBEUCloth(on: root)
        addBEUBase(on: root)
        addBEUShadow(on: root)
        polishSoftSkullCapMossCrestMaterials(on: root)
    }

    private static func addBEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkullCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEUStems(on root: SCNNode) {
        if root.childNode(withName: "htBEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkullCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkullCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEUBees(on root: SCNNode) {
        if root.childNode(withName: "htBEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkullCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEUDew(on root: SCNNode) {
        if root.childNode(withName: "htBEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkullCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkullCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkullCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEUStone(on root: SCNNode) {
        if root.childNode(withName: "htBEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkullCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSkullCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSkullCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEUBase(on root: SCNNode) {
        if root.childNode(withName: "htBEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSkullCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSkullCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkullCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
