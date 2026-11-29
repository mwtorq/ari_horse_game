import SceneKit
import UIKit

/// Soft HT SoftAVModelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAVModelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBUBlooms(on: root)
        addGBUStems(on: root)
        addGBULeaves(on: root)
        addGBUBees(on: root)
        addGBUDew(on: root)
        addGBUGrass(on: root)
        addGBUButterfly(on: root)
        addGBUStone(on: root)
        addGBUSoil(on: root)
        addGBUCloth(on: root)
        addGBUBase(on: root)
        addGBUShadow(on: root)
        polishSoftAVModelBarnMossCrestMaterials(on: root)
    }

    private static func addGBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAVModelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBUStems(on root: SCNNode) {
        if root.childNode(withName: "htGBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAVModelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAVModelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBUBees(on root: SCNNode) {
        if root.childNode(withName: "htGBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAVModelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBUDew(on root: SCNNode) {
        if root.childNode(withName: "htGBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAVModelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAVModelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAVModelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBUStone(on root: SCNNode) {
        if root.childNode(withName: "htGBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAVModelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAVModelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAVModelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBUBase(on root: SCNNode) {
        if root.childNode(withName: "htGBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAVModelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAVModelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAVModelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
