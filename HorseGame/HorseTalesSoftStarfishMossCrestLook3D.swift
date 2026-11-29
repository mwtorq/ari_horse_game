import SceneKit
import UIKit

/// Soft HT SoftStarfishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarfishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTejBlooms(on: root)
        addTejStems(on: root)
        addTejLeaves(on: root)
        addTejBees(on: root)
        addTejDew(on: root)
        addTejGrass(on: root)
        addTejButterfly(on: root)
        addTejStone(on: root)
        addTejSoil(on: root)
        addTejCloth(on: root)
        addTejBase(on: root)
        addTejShadow(on: root)
        polishSoftStarfishMossCrestMaterials(on: root)
    }

    private static func addTejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarfishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTejStems(on root: SCNNode) {
        if root.childNode(withName: "htTejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarfishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarfishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTejBees(on root: SCNNode) {
        if root.childNode(withName: "htTejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarfishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTejDew(on root: SCNNode) {
        if root.childNode(withName: "htTejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarfishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTejGrass(on root: SCNNode) {
        if root.childNode(withName: "htTejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarfishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarfishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTejStone(on root: SCNNode) {
        if root.childNode(withName: "htTejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarfishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTejSoil(on root: SCNNode) {
        if root.childNode(withName: "htTejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarfishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTejCloth(on root: SCNNode) {
        if root.childNode(withName: "htTejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarfishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTejBase(on root: SCNNode) {
        if root.childNode(withName: "htTejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarfishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTejShadow(on root: SCNNode) {
        if root.childNode(withName: "htTejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTejShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarfishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarfishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
