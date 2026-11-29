import SceneKit
import UIKit

/// Soft HT SoftThroatlessShearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThroatlessShearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVUBlooms(on: root)
        addEVUStems(on: root)
        addEVULeaves(on: root)
        addEVUBees(on: root)
        addEVUDew(on: root)
        addEVUGrass(on: root)
        addEVUButterfly(on: root)
        addEVUStone(on: root)
        addEVUSoil(on: root)
        addEVUCloth(on: root)
        addEVUBase(on: root)
        addEVUShadow(on: root)
        polishSoftThroatlessShearMossCrestMaterials(on: root)
    }

    private static func addEVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThroatlessShearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVUStems(on root: SCNNode) {
        if root.childNode(withName: "htEVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThroatlessShearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThroatlessShearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVUBees(on root: SCNNode) {
        if root.childNode(withName: "htEVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThroatlessShearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVUDew(on root: SCNNode) {
        if root.childNode(withName: "htEVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThroatlessShearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThroatlessShearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThroatlessShearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVUStone(on root: SCNNode) {
        if root.childNode(withName: "htEVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThroatlessShearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThroatlessShearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThroatlessShearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVUBase(on root: SCNNode) {
        if root.childNode(withName: "htEVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThroatlessShearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThroatlessShearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThroatlessShearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
