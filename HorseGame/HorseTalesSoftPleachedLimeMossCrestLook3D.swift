import SceneKit
import UIKit

/// Soft HT SoftPleachedLimeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPleachedLimeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPABlooms(on: root)
        addAPAStems(on: root)
        addAPALeaves(on: root)
        addAPABees(on: root)
        addAPADew(on: root)
        addAPAGrass(on: root)
        addAPAButterfly(on: root)
        addAPAStone(on: root)
        addAPASoil(on: root)
        addAPACloth(on: root)
        addAPABase(on: root)
        addAPAShadow(on: root)
        polishSoftPleachedLimeMossCrestMaterials(on: root)
    }

    private static func addAPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPleachedLimeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPAStems(on root: SCNNode) {
        if root.childNode(withName: "htAPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPleachedLimeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPleachedLimeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPABees(on root: SCNNode) {
        if root.childNode(withName: "htAPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPleachedLimeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPADew(on root: SCNNode) {
        if root.childNode(withName: "htAPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPleachedLimeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPleachedLimeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPleachedLimeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPAStone(on root: SCNNode) {
        if root.childNode(withName: "htAPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPleachedLimeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPASoil(on root: SCNNode) {
        if root.childNode(withName: "htAPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPleachedLimeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPACloth(on root: SCNNode) {
        if root.childNode(withName: "htAPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPleachedLimeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPABase(on root: SCNNode) {
        if root.childNode(withName: "htAPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPleachedLimeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPleachedLimeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPleachedLimeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
