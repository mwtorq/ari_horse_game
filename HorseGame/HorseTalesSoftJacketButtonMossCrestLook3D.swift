import SceneKit
import UIKit

/// Soft HT SoftJacketButtonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketButtonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIUBlooms(on: root)
        addIIUStems(on: root)
        addIIULeaves(on: root)
        addIIUBees(on: root)
        addIIUDew(on: root)
        addIIUGrass(on: root)
        addIIUButterfly(on: root)
        addIIUStone(on: root)
        addIIUSoil(on: root)
        addIIUCloth(on: root)
        addIIUBase(on: root)
        addIIUShadow(on: root)
        polishSoftJacketButtonMossCrestMaterials(on: root)
    }

    private static func addIIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketButtonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIUStems(on root: SCNNode) {
        if root.childNode(withName: "htIIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketButtonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketButtonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIUBees(on root: SCNNode) {
        if root.childNode(withName: "htIIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketButtonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIUDew(on root: SCNNode) {
        if root.childNode(withName: "htIIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketButtonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketButtonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketButtonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIUStone(on root: SCNNode) {
        if root.childNode(withName: "htIIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketButtonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketButtonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketButtonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIUBase(on root: SCNNode) {
        if root.childNode(withName: "htIIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketButtonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketButtonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketButtonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
