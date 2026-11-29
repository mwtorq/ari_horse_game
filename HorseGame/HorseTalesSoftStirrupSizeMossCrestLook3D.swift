import SceneKit
import UIKit

/// Soft HT SoftStirrupSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWZBlooms(on: root)
        addHWZStems(on: root)
        addHWZLeaves(on: root)
        addHWZBees(on: root)
        addHWZDew(on: root)
        addHWZGrass(on: root)
        addHWZButterfly(on: root)
        addHWZStone(on: root)
        addHWZSoil(on: root)
        addHWZCloth(on: root)
        addHWZBase(on: root)
        addHWZShadow(on: root)
        polishSoftStirrupSizeMossCrestMaterials(on: root)
    }

    private static func addHWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWZStems(on root: SCNNode) {
        if root.childNode(withName: "htHWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWZBees(on root: SCNNode) {
        if root.childNode(withName: "htHWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWZDew(on root: SCNNode) {
        if root.childNode(withName: "htHWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWZStone(on root: SCNNode) {
        if root.childNode(withName: "htHWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWZBase(on root: SCNNode) {
        if root.childNode(withName: "htHWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
