import SceneKit
import UIKit

/// Soft HT SoftLavenderCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLavenderCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLawBlooms(on: root)
        addLawStems(on: root)
        addLawLeaves(on: root)
        addLawBees(on: root)
        addLawDew(on: root)
        addLawGrass(on: root)
        addLawButterfly(on: root)
        addLawStone(on: root)
        addLawSoil(on: root)
        addLawCloth(on: root)
        addLawBase(on: root)
        addLawShadow(on: root)
        polishSoftLavenderCrestMaterials(on: root)
    }

    private static func addLawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLavenderCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLawStems(on root: SCNNode) {
        if root.childNode(withName: "htLawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLavenderCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLavenderCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLawBees(on root: SCNNode) {
        if root.childNode(withName: "htLawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLavenderCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLawDew(on root: SCNNode) {
        if root.childNode(withName: "htLawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLavenderCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLawGrass(on root: SCNNode) {
        if root.childNode(withName: "htLawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLavenderCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLavenderCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLawStone(on root: SCNNode) {
        if root.childNode(withName: "htLawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLavenderCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLawSoil(on root: SCNNode) {
        if root.childNode(withName: "htLawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLawCloth(on root: SCNNode) {
        if root.childNode(withName: "htLawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLawBase(on root: SCNNode) {
        if root.childNode(withName: "htLawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLawShadow(on root: SCNNode) {
        if root.childNode(withName: "htLawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLawShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLavenderCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLavenderCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
