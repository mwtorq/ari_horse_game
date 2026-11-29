import SceneKit
import UIKit

/// Soft HT SoftLeccinumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeccinumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLecBlooms(on: root)
        addLecStems(on: root)
        addLecLeaves(on: root)
        addLecBees(on: root)
        addLecDew(on: root)
        addLecGrass(on: root)
        addLecButterfly(on: root)
        addLecStone(on: root)
        addLecSoil(on: root)
        addLecCloth(on: root)
        addLecBase(on: root)
        addLecShadow(on: root)
        polishSoftLeccinumCrestMaterials(on: root)
    }

    private static func addLecBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLecBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeccinumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLecStems(on root: SCNNode) {
        if root.childNode(withName: "htLecStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeccinumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLecLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLecLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeccinumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLecBees(on root: SCNNode) {
        if root.childNode(withName: "htLecBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeccinumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLecDew(on root: SCNNode) {
        if root.childNode(withName: "htLecDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeccinumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLecGrass(on root: SCNNode) {
        if root.childNode(withName: "htLecGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeccinumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLecButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLecButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeccinumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLecStone(on root: SCNNode) {
        if root.childNode(withName: "htLecStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeccinumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLecSoil(on root: SCNNode) {
        if root.childNode(withName: "htLecSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeccinumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLecCloth(on root: SCNNode) {
        if root.childNode(withName: "htLecCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeccinumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLecBase(on root: SCNNode) {
        if root.childNode(withName: "htLecBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeccinumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLecShadow(on root: SCNNode) {
        if root.childNode(withName: "htLecShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLecShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeccinumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeccinumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
