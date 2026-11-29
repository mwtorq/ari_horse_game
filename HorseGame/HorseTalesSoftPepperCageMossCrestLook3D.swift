import SceneKit
import UIKit

/// Soft HT SoftPepperCageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPepperCageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPKBlooms(on: root)
        addAPKStems(on: root)
        addAPKLeaves(on: root)
        addAPKBees(on: root)
        addAPKDew(on: root)
        addAPKGrass(on: root)
        addAPKButterfly(on: root)
        addAPKStone(on: root)
        addAPKSoil(on: root)
        addAPKCloth(on: root)
        addAPKBase(on: root)
        addAPKShadow(on: root)
        polishSoftPepperCageMossCrestMaterials(on: root)
    }

    private static func addAPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPepperCageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPKStems(on root: SCNNode) {
        if root.childNode(withName: "htAPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPepperCageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPepperCageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPKBees(on root: SCNNode) {
        if root.childNode(withName: "htAPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPepperCageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPKDew(on root: SCNNode) {
        if root.childNode(withName: "htAPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPepperCageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPepperCageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPepperCageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPKStone(on root: SCNNode) {
        if root.childNode(withName: "htAPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPepperCageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperCageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperCageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPKBase(on root: SCNNode) {
        if root.childNode(withName: "htAPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperCageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPepperCageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPepperCageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
