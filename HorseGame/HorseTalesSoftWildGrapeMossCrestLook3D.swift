import SceneKit
import UIKit

/// Soft HT SoftWildGrapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildGrapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQlwBlooms(on: root)
        addQlwStems(on: root)
        addQlwLeaves(on: root)
        addQlwBees(on: root)
        addQlwDew(on: root)
        addQlwGrass(on: root)
        addQlwButterfly(on: root)
        addQlwStone(on: root)
        addQlwSoil(on: root)
        addQlwCloth(on: root)
        addQlwBase(on: root)
        addQlwShadow(on: root)
        polishSoftWildGrapeMossCrestMaterials(on: root)
    }

    private static func addQlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildGrapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQlwStems(on root: SCNNode) {
        if root.childNode(withName: "htQlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildGrapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildGrapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQlwBees(on root: SCNNode) {
        if root.childNode(withName: "htQlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildGrapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQlwDew(on root: SCNNode) {
        if root.childNode(withName: "htQlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildGrapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildGrapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildGrapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQlwStone(on root: SCNNode) {
        if root.childNode(withName: "htQlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildGrapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWildGrapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWildGrapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQlwBase(on root: SCNNode) {
        if root.childNode(withName: "htQlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWildGrapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQlwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWildGrapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildGrapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
