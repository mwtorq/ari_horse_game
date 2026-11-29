import SceneKit
import UIKit

/// Soft HT SoftUnibitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUnibitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDZBlooms(on: root)
        addDDZStems(on: root)
        addDDZLeaves(on: root)
        addDDZBees(on: root)
        addDDZDew(on: root)
        addDDZGrass(on: root)
        addDDZButterfly(on: root)
        addDDZStone(on: root)
        addDDZSoil(on: root)
        addDDZCloth(on: root)
        addDDZBase(on: root)
        addDDZShadow(on: root)
        polishSoftUnibitMossCrestMaterials(on: root)
    }

    private static func addDDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUnibitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDZStems(on root: SCNNode) {
        if root.childNode(withName: "htDDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUnibitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUnibitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDZBees(on root: SCNNode) {
        if root.childNode(withName: "htDDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUnibitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDZDew(on root: SCNNode) {
        if root.childNode(withName: "htDDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUnibitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUnibitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUnibitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDZStone(on root: SCNNode) {
        if root.childNode(withName: "htDDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUnibitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUnibitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUnibitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDZBase(on root: SCNNode) {
        if root.childNode(withName: "htDDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUnibitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUnibitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUnibitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
