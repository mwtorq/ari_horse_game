import SceneKit
import UIKit

/// Soft HT SoftTurtleShellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurtleShellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZmjBlooms(on: root)
        addZmjStems(on: root)
        addZmjLeaves(on: root)
        addZmjBees(on: root)
        addZmjDew(on: root)
        addZmjGrass(on: root)
        addZmjButterfly(on: root)
        addZmjStone(on: root)
        addZmjSoil(on: root)
        addZmjCloth(on: root)
        addZmjBase(on: root)
        addZmjShadow(on: root)
        polishSoftTurtleShellMossCrestMaterials(on: root)
    }

    private static func addZmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurtleShellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmjStems(on root: SCNNode) {
        if root.childNode(withName: "htZmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurtleShellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurtleShellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZmjBees(on root: SCNNode) {
        if root.childNode(withName: "htZmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurtleShellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmjDew(on root: SCNNode) {
        if root.childNode(withName: "htZmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurtleShellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htZmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurtleShellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurtleShellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmjStone(on root: SCNNode) {
        if root.childNode(withName: "htZmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurtleShellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htZmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurtleShellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htZmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurtleShellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmjBase(on root: SCNNode) {
        if root.childNode(withName: "htZmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurtleShellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htZmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurtleShellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurtleShellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
