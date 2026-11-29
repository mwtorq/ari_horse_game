import SceneKit
import UIKit

/// Soft HT SoftWhistleBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhistleBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBKBlooms(on: root)
        addEBKStems(on: root)
        addEBKLeaves(on: root)
        addEBKBees(on: root)
        addEBKDew(on: root)
        addEBKGrass(on: root)
        addEBKButterfly(on: root)
        addEBKStone(on: root)
        addEBKSoil(on: root)
        addEBKCloth(on: root)
        addEBKBase(on: root)
        addEBKShadow(on: root)
        polishSoftWhistleBoxMossCrestMaterials(on: root)
    }

    private static func addEBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhistleBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBKStems(on root: SCNNode) {
        if root.childNode(withName: "htEBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhistleBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhistleBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBKBees(on root: SCNNode) {
        if root.childNode(withName: "htEBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhistleBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBKDew(on root: SCNNode) {
        if root.childNode(withName: "htEBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhistleBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhistleBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhistleBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBKStone(on root: SCNNode) {
        if root.childNode(withName: "htEBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhistleBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhistleBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhistleBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBKBase(on root: SCNNode) {
        if root.childNode(withName: "htEBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhistleBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhistleBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhistleBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
