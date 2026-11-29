import SceneKit
import UIKit

/// Soft HT SoftGeneratorCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGeneratorCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBZBlooms(on: root)
        addEBZStems(on: root)
        addEBZLeaves(on: root)
        addEBZBees(on: root)
        addEBZDew(on: root)
        addEBZGrass(on: root)
        addEBZButterfly(on: root)
        addEBZStone(on: root)
        addEBZSoil(on: root)
        addEBZCloth(on: root)
        addEBZBase(on: root)
        addEBZShadow(on: root)
        polishSoftGeneratorCoverMossCrestMaterials(on: root)
    }

    private static func addEBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGeneratorCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBZStems(on root: SCNNode) {
        if root.childNode(withName: "htEBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGeneratorCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGeneratorCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBZBees(on root: SCNNode) {
        if root.childNode(withName: "htEBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGeneratorCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBZDew(on root: SCNNode) {
        if root.childNode(withName: "htEBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGeneratorCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGeneratorCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGeneratorCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBZStone(on root: SCNNode) {
        if root.childNode(withName: "htEBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGeneratorCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeneratorCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeneratorCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBZBase(on root: SCNNode) {
        if root.childNode(withName: "htEBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeneratorCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeneratorCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGeneratorCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
