import SceneKit
import UIKit

/// Soft HT SoftSwaleBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwaleBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQIBlooms(on: root)
        addAQIStems(on: root)
        addAQILeaves(on: root)
        addAQIBees(on: root)
        addAQIDew(on: root)
        addAQIGrass(on: root)
        addAQIButterfly(on: root)
        addAQIStone(on: root)
        addAQISoil(on: root)
        addAQICloth(on: root)
        addAQIBase(on: root)
        addAQIShadow(on: root)
        polishSoftSwaleBedMossCrestMaterials(on: root)
    }

    private static func addAQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwaleBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQIStems(on root: SCNNode) {
        if root.childNode(withName: "htAQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwaleBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwaleBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQIBees(on root: SCNNode) {
        if root.childNode(withName: "htAQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwaleBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQIDew(on root: SCNNode) {
        if root.childNode(withName: "htAQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwaleBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwaleBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwaleBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQIStone(on root: SCNNode) {
        if root.childNode(withName: "htAQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwaleBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQISoil(on root: SCNNode) {
        if root.childNode(withName: "htAQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSwaleBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQICloth(on root: SCNNode) {
        if root.childNode(withName: "htAQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSwaleBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQIBase(on root: SCNNode) {
        if root.childNode(withName: "htAQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSwaleBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSwaleBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwaleBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
