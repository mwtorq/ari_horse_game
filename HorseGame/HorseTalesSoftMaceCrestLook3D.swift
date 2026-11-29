import SceneKit
import UIKit

/// Soft HT SoftMaceCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaceCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMadBlooms(on: root)
        addMadStems(on: root)
        addMadLeaves(on: root)
        addMadBees(on: root)
        addMadDew(on: root)
        addMadGrass(on: root)
        addMadButterfly(on: root)
        addMadStone(on: root)
        addMadSoil(on: root)
        addMadCloth(on: root)
        addMadBase(on: root)
        addMadShadow(on: root)
        polishSoftMaceCrestMaterials(on: root)
    }

    private static func addMadBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMadBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaceCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMadStems(on root: SCNNode) {
        if root.childNode(withName: "htMadStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaceCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMadLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMadLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaceCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMadBees(on root: SCNNode) {
        if root.childNode(withName: "htMadBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaceCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMadDew(on root: SCNNode) {
        if root.childNode(withName: "htMadDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaceCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMadGrass(on root: SCNNode) {
        if root.childNode(withName: "htMadGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaceCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMadButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMadButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaceCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMadStone(on root: SCNNode) {
        if root.childNode(withName: "htMadStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaceCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMadSoil(on root: SCNNode) {
        if root.childNode(withName: "htMadSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMaceCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMadCloth(on root: SCNNode) {
        if root.childNode(withName: "htMadCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMaceCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMadBase(on root: SCNNode) {
        if root.childNode(withName: "htMadBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMaceCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMadShadow(on root: SCNNode) {
        if root.childNode(withName: "htMadShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMadShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMaceCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaceCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
