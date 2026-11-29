import SceneKit
import UIKit

/// Soft HT SoftChapsLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGUBlooms(on: root)
        addIGUStems(on: root)
        addIGULeaves(on: root)
        addIGUBees(on: root)
        addIGUDew(on: root)
        addIGUGrass(on: root)
        addIGUButterfly(on: root)
        addIGUStone(on: root)
        addIGUSoil(on: root)
        addIGUCloth(on: root)
        addIGUBase(on: root)
        addIGUShadow(on: root)
        polishSoftChapsLabelMossCrestMaterials(on: root)
    }

    private static func addIGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGUStems(on root: SCNNode) {
        if root.childNode(withName: "htIGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGUBees(on root: SCNNode) {
        if root.childNode(withName: "htIGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGUDew(on root: SCNNode) {
        if root.childNode(withName: "htIGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGUStone(on root: SCNNode) {
        if root.childNode(withName: "htIGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGUBase(on root: SCNNode) {
        if root.childNode(withName: "htIGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChapsLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
