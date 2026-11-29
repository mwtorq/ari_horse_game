import SceneKit
import UIKit

/// Soft HT SoftPoleBendMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoleBendMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZIBlooms(on: root)
        addAZIStems(on: root)
        addAZILeaves(on: root)
        addAZIBees(on: root)
        addAZIDew(on: root)
        addAZIGrass(on: root)
        addAZIButterfly(on: root)
        addAZIStone(on: root)
        addAZISoil(on: root)
        addAZICloth(on: root)
        addAZIBase(on: root)
        addAZIShadow(on: root)
        polishSoftPoleBendMossCrestMaterials(on: root)
    }

    private static func addAZIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoleBendMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZIStems(on root: SCNNode) {
        if root.childNode(withName: "htAZIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoleBendMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZILeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoleBendMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZIBees(on root: SCNNode) {
        if root.childNode(withName: "htAZIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoleBendMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZIDew(on root: SCNNode) {
        if root.childNode(withName: "htAZIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoleBendMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoleBendMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoleBendMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZIStone(on root: SCNNode) {
        if root.childNode(withName: "htAZIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoleBendMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZISoil(on root: SCNNode) {
        if root.childNode(withName: "htAZISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZISoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoleBendMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZICloth(on root: SCNNode) {
        if root.childNode(withName: "htAZICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZICloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoleBendMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZIBase(on root: SCNNode) {
        if root.childNode(withName: "htAZIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoleBendMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZIShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoleBendMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoleBendMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
