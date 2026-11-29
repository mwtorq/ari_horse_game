import SceneKit
import UIKit

/// Soft HT SoftBlazingSpikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazingSpikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBzcBlooms(on: root)
        addBzcStems(on: root)
        addBzcLeaves(on: root)
        addBzcBees(on: root)
        addBzcDew(on: root)
        addBzcGrass(on: root)
        addBzcButterfly(on: root)
        addBzcStone(on: root)
        addBzcSoil(on: root)
        addBzcCloth(on: root)
        addBzcBase(on: root)
        addBzcShadow(on: root)
        polishSoftBlazingSpikeCrestMaterials(on: root)
    }

    private static func addBzcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBzcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazingSpikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzcStems(on root: SCNNode) {
        if root.childNode(withName: "htBzcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazingSpikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBzcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazingSpikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBzcBees(on root: SCNNode) {
        if root.childNode(withName: "htBzcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazingSpikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzcDew(on root: SCNNode) {
        if root.childNode(withName: "htBzcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazingSpikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBzcGrass(on root: SCNNode) {
        if root.childNode(withName: "htBzcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazingSpikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBzcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBzcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazingSpikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzcStone(on root: SCNNode) {
        if root.childNode(withName: "htBzcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazingSpikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzcSoil(on root: SCNNode) {
        if root.childNode(withName: "htBzcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlazingSpikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzcCloth(on root: SCNNode) {
        if root.childNode(withName: "htBzcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlazingSpikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzcBase(on root: SCNNode) {
        if root.childNode(withName: "htBzcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlazingSpikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzcShadow(on root: SCNNode) {
        if root.childNode(withName: "htBzcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlazingSpikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazingSpikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
