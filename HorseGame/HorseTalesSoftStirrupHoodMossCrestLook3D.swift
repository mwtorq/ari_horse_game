import SceneKit
import UIKit

/// Soft HT SoftStirrupHoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupHoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYDBlooms(on: root)
        addAYDStems(on: root)
        addAYDLeaves(on: root)
        addAYDBees(on: root)
        addAYDDew(on: root)
        addAYDGrass(on: root)
        addAYDButterfly(on: root)
        addAYDStone(on: root)
        addAYDSoil(on: root)
        addAYDCloth(on: root)
        addAYDBase(on: root)
        addAYDShadow(on: root)
        polishSoftStirrupHoodMossCrestMaterials(on: root)
    }

    private static func addAYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupHoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYDStems(on root: SCNNode) {
        if root.childNode(withName: "htAYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupHoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupHoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYDBees(on root: SCNNode) {
        if root.childNode(withName: "htAYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupHoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYDDew(on root: SCNNode) {
        if root.childNode(withName: "htAYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupHoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupHoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupHoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYDStone(on root: SCNNode) {
        if root.childNode(withName: "htAYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupHoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupHoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupHoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYDBase(on root: SCNNode) {
        if root.childNode(withName: "htAYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupHoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupHoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupHoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
