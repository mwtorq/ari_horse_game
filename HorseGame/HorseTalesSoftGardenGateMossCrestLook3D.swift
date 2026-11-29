import SceneKit
import UIKit

/// Soft HT SoftGardenGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGardenGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOsyBlooms(on: root)
        addOsyStems(on: root)
        addOsyLeaves(on: root)
        addOsyBees(on: root)
        addOsyDew(on: root)
        addOsyGrass(on: root)
        addOsyButterfly(on: root)
        addOsyStone(on: root)
        addOsySoil(on: root)
        addOsyCloth(on: root)
        addOsyBase(on: root)
        addOsyShadow(on: root)
        polishSoftGardenGateMossCrestMaterials(on: root)
    }

    private static func addOsyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOsyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGardenGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsyStems(on root: SCNNode) {
        if root.childNode(withName: "htOsyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGardenGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOsyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGardenGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOsyBees(on root: SCNNode) {
        if root.childNode(withName: "htOsyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGardenGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsyDew(on root: SCNNode) {
        if root.childNode(withName: "htOsyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGardenGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOsyGrass(on root: SCNNode) {
        if root.childNode(withName: "htOsyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGardenGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOsyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOsyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGardenGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsyStone(on root: SCNNode) {
        if root.childNode(withName: "htOsyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGardenGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsySoil(on root: SCNNode) {
        if root.childNode(withName: "htOsySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardenGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsyCloth(on root: SCNNode) {
        if root.childNode(withName: "htOsyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardenGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsyBase(on root: SCNNode) {
        if root.childNode(withName: "htOsyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardenGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsyShadow(on root: SCNNode) {
        if root.childNode(withName: "htOsyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardenGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGardenGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
