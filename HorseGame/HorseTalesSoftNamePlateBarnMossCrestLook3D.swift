import SceneKit
import UIKit

/// Soft HT SoftNamePlateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNamePlateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQUBlooms(on: root)
        addFQUStems(on: root)
        addFQULeaves(on: root)
        addFQUBees(on: root)
        addFQUDew(on: root)
        addFQUGrass(on: root)
        addFQUButterfly(on: root)
        addFQUStone(on: root)
        addFQUSoil(on: root)
        addFQUCloth(on: root)
        addFQUBase(on: root)
        addFQUShadow(on: root)
        polishSoftNamePlateBarnMossCrestMaterials(on: root)
    }

    private static func addFQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNamePlateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQUStems(on root: SCNNode) {
        if root.childNode(withName: "htFQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNamePlateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNamePlateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQUBees(on root: SCNNode) {
        if root.childNode(withName: "htFQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNamePlateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQUDew(on root: SCNNode) {
        if root.childNode(withName: "htFQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNamePlateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNamePlateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNamePlateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQUStone(on root: SCNNode) {
        if root.childNode(withName: "htFQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNamePlateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamePlateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamePlateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQUBase(on root: SCNNode) {
        if root.childNode(withName: "htFQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamePlateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamePlateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNamePlateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
