import SceneKit
import UIKit

/// Soft HT SoftAeratorPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAeratorPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOZBlooms(on: root)
        addDOZStems(on: root)
        addDOZLeaves(on: root)
        addDOZBees(on: root)
        addDOZDew(on: root)
        addDOZGrass(on: root)
        addDOZButterfly(on: root)
        addDOZStone(on: root)
        addDOZSoil(on: root)
        addDOZCloth(on: root)
        addDOZBase(on: root)
        addDOZShadow(on: root)
        polishSoftAeratorPlugMossCrestMaterials(on: root)
    }

    private static func addDOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAeratorPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOZStems(on root: SCNNode) {
        if root.childNode(withName: "htDOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAeratorPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAeratorPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOZBees(on root: SCNNode) {
        if root.childNode(withName: "htDOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAeratorPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOZDew(on root: SCNNode) {
        if root.childNode(withName: "htDOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAeratorPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAeratorPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAeratorPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOZStone(on root: SCNNode) {
        if root.childNode(withName: "htDOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAeratorPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAeratorPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAeratorPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOZBase(on root: SCNNode) {
        if root.childNode(withName: "htDOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAeratorPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAeratorPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAeratorPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
