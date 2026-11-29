import SceneKit
import UIKit

/// Soft HT SoftMistletoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMistletoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYlwBlooms(on: root)
        addYlwStems(on: root)
        addYlwLeaves(on: root)
        addYlwBees(on: root)
        addYlwDew(on: root)
        addYlwGrass(on: root)
        addYlwButterfly(on: root)
        addYlwStone(on: root)
        addYlwSoil(on: root)
        addYlwCloth(on: root)
        addYlwBase(on: root)
        addYlwShadow(on: root)
        polishSoftMistletoeMossCrestMaterials(on: root)
    }

    private static func addYlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMistletoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYlwStems(on root: SCNNode) {
        if root.childNode(withName: "htYlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMistletoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMistletoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYlwBees(on root: SCNNode) {
        if root.childNode(withName: "htYlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMistletoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYlwDew(on root: SCNNode) {
        if root.childNode(withName: "htYlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMistletoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMistletoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMistletoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYlwStone(on root: SCNNode) {
        if root.childNode(withName: "htYlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMistletoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMistletoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMistletoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYlwBase(on root: SCNNode) {
        if root.childNode(withName: "htYlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMistletoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYlwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMistletoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMistletoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
