import SceneKit
import UIKit

/// Soft HT SoftThreeSquareCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreeSquareCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKggBlooms(on: root)
        addKggStems(on: root)
        addKggLeaves(on: root)
        addKggBees(on: root)
        addKggDew(on: root)
        addKggGrass(on: root)
        addKggButterfly(on: root)
        addKggStone(on: root)
        addKggSoil(on: root)
        addKggCloth(on: root)
        addKggBase(on: root)
        addKggShadow(on: root)
        polishSoftThreeSquareCrestMaterials(on: root)
    }

    private static func addKggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreeSquareCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKggStems(on root: SCNNode) {
        if root.childNode(withName: "htKggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreeSquareCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreeSquareCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKggBees(on root: SCNNode) {
        if root.childNode(withName: "htKggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreeSquareCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKggDew(on root: SCNNode) {
        if root.childNode(withName: "htKggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreeSquareCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKggGrass(on root: SCNNode) {
        if root.childNode(withName: "htKggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreeSquareCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreeSquareCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKggStone(on root: SCNNode) {
        if root.childNode(withName: "htKggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreeSquareCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKggSoil(on root: SCNNode) {
        if root.childNode(withName: "htKggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreeSquareCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKggCloth(on root: SCNNode) {
        if root.childNode(withName: "htKggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreeSquareCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKggBase(on root: SCNNode) {
        if root.childNode(withName: "htKggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreeSquareCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKggShadow(on root: SCNNode) {
        if root.childNode(withName: "htKggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKggShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreeSquareCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreeSquareCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
