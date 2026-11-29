import SceneKit
import UIKit

/// Soft HT SoftOutsideCaliperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOutsideCaliperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFUBlooms(on: root)
        addEFUStems(on: root)
        addEFULeaves(on: root)
        addEFUBees(on: root)
        addEFUDew(on: root)
        addEFUGrass(on: root)
        addEFUButterfly(on: root)
        addEFUStone(on: root)
        addEFUSoil(on: root)
        addEFUCloth(on: root)
        addEFUBase(on: root)
        addEFUShadow(on: root)
        polishSoftOutsideCaliperMossCrestMaterials(on: root)
    }

    private static func addEFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOutsideCaliperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFUStems(on root: SCNNode) {
        if root.childNode(withName: "htEFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOutsideCaliperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOutsideCaliperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFUBees(on root: SCNNode) {
        if root.childNode(withName: "htEFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOutsideCaliperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFUDew(on root: SCNNode) {
        if root.childNode(withName: "htEFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOutsideCaliperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOutsideCaliperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOutsideCaliperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFUStone(on root: SCNNode) {
        if root.childNode(withName: "htEFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOutsideCaliperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutsideCaliperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutsideCaliperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFUBase(on root: SCNNode) {
        if root.childNode(withName: "htEFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutsideCaliperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOutsideCaliperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOutsideCaliperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
