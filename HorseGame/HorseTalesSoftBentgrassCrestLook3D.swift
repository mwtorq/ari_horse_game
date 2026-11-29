import SceneKit
import UIKit

/// Soft HT SoftBentgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBentgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBtgBlooms(on: root)
        addBtgStems(on: root)
        addBtgLeaves(on: root)
        addBtgBees(on: root)
        addBtgDew(on: root)
        addBtgGrass(on: root)
        addBtgButterfly(on: root)
        addBtgStone(on: root)
        addBtgSoil(on: root)
        addBtgCloth(on: root)
        addBtgBase(on: root)
        addBtgShadow(on: root)
        polishSoftBentgrassCrestMaterials(on: root)
    }

    private static func addBtgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBentgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtgStems(on root: SCNNode) {
        if root.childNode(withName: "htBtgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBentgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBentgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtgBees(on root: SCNNode) {
        if root.childNode(withName: "htBtgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBentgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtgDew(on root: SCNNode) {
        if root.childNode(withName: "htBtgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBentgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtgGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBentgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBentgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtgStone(on root: SCNNode) {
        if root.childNode(withName: "htBtgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBentgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtgSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBentgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtgCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBentgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtgBase(on root: SCNNode) {
        if root.childNode(withName: "htBtgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBentgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtgShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtgShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBentgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBentgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
