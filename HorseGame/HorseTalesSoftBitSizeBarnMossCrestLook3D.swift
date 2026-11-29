import SceneKit
import UIKit

/// Soft HT SoftBitSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZUBlooms(on: root)
        addHZUStems(on: root)
        addHZULeaves(on: root)
        addHZUBees(on: root)
        addHZUDew(on: root)
        addHZUGrass(on: root)
        addHZUButterfly(on: root)
        addHZUStone(on: root)
        addHZUSoil(on: root)
        addHZUCloth(on: root)
        addHZUBase(on: root)
        addHZUShadow(on: root)
        polishSoftBitSizeBarnMossCrestMaterials(on: root)
    }

    private static func addHZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZUStems(on root: SCNNode) {
        if root.childNode(withName: "htHZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZUBees(on root: SCNNode) {
        if root.childNode(withName: "htHZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZUDew(on root: SCNNode) {
        if root.childNode(withName: "htHZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZUStone(on root: SCNNode) {
        if root.childNode(withName: "htHZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZUBase(on root: SCNNode) {
        if root.childNode(withName: "htHZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
