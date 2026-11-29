import SceneKit
import UIKit

/// Soft HT SoftSpurBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBUBlooms(on: root)
        addIBUStems(on: root)
        addIBULeaves(on: root)
        addIBUBees(on: root)
        addIBUDew(on: root)
        addIBUGrass(on: root)
        addIBUButterfly(on: root)
        addIBUStone(on: root)
        addIBUSoil(on: root)
        addIBUCloth(on: root)
        addIBUBase(on: root)
        addIBUShadow(on: root)
        polishSoftSpurBrushMossCrestMaterials(on: root)
    }

    private static func addIBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBUStems(on root: SCNNode) {
        if root.childNode(withName: "htIBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBUBees(on root: SCNNode) {
        if root.childNode(withName: "htIBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBUDew(on root: SCNNode) {
        if root.childNode(withName: "htIBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBUStone(on root: SCNNode) {
        if root.childNode(withName: "htIBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBUBase(on root: SCNNode) {
        if root.childNode(withName: "htIBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
