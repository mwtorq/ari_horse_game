import SceneKit
import UIKit

/// Soft HT SoftKeylessChuckMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKeylessChuckMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEIBlooms(on: root)
        addDEIStems(on: root)
        addDEILeaves(on: root)
        addDEIBees(on: root)
        addDEIDew(on: root)
        addDEIGrass(on: root)
        addDEIButterfly(on: root)
        addDEIStone(on: root)
        addDEISoil(on: root)
        addDEICloth(on: root)
        addDEIBase(on: root)
        addDEIShadow(on: root)
        polishSoftKeylessChuckMossCrestMaterials(on: root)
    }

    private static func addDEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softKeylessChuckMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEIStems(on root: SCNNode) {
        if root.childNode(withName: "htDEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softKeylessChuckMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softKeylessChuckMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEIBees(on root: SCNNode) {
        if root.childNode(withName: "htDEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softKeylessChuckMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEIDew(on root: SCNNode) {
        if root.childNode(withName: "htDEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softKeylessChuckMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softKeylessChuckMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softKeylessChuckMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEIStone(on root: SCNNode) {
        if root.childNode(withName: "htDEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softKeylessChuckMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEISoil(on root: SCNNode) {
        if root.childNode(withName: "htDEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeylessChuckMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEICloth(on root: SCNNode) {
        if root.childNode(withName: "htDEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeylessChuckMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEIBase(on root: SCNNode) {
        if root.childNode(withName: "htDEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeylessChuckMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKeylessChuckMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKeylessChuckMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
