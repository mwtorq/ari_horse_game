import SceneKit
import UIKit

/// Soft HT SoftStableSlideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSlideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQVBlooms(on: root)
        addGQVStems(on: root)
        addGQVLeaves(on: root)
        addGQVBees(on: root)
        addGQVDew(on: root)
        addGQVGrass(on: root)
        addGQVButterfly(on: root)
        addGQVStone(on: root)
        addGQVSoil(on: root)
        addGQVCloth(on: root)
        addGQVBase(on: root)
        addGQVShadow(on: root)
        polishSoftStableSlideMossCrestMaterials(on: root)
    }

    private static func addGQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSlideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQVStems(on root: SCNNode) {
        if root.childNode(withName: "htGQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSlideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSlideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQVBees(on root: SCNNode) {
        if root.childNode(withName: "htGQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSlideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQVDew(on root: SCNNode) {
        if root.childNode(withName: "htGQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSlideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSlideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSlideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQVStone(on root: SCNNode) {
        if root.childNode(withName: "htGQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSlideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableSlideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableSlideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQVBase(on root: SCNNode) {
        if root.childNode(withName: "htGQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableSlideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableSlideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSlideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
