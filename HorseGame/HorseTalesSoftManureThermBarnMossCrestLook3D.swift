import SceneKit
import UIKit

/// Soft HT SoftManureThermBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureThermBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYABlooms(on: root)
        addGYAStems(on: root)
        addGYALeaves(on: root)
        addGYABees(on: root)
        addGYADew(on: root)
        addGYAGrass(on: root)
        addGYAButterfly(on: root)
        addGYAStone(on: root)
        addGYASoil(on: root)
        addGYACloth(on: root)
        addGYABase(on: root)
        addGYAShadow(on: root)
        polishSoftManureThermBarnMossCrestMaterials(on: root)
    }

    private static func addGYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureThermBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYAStems(on root: SCNNode) {
        if root.childNode(withName: "htGYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureThermBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureThermBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYABees(on root: SCNNode) {
        if root.childNode(withName: "htGYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureThermBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYADew(on root: SCNNode) {
        if root.childNode(withName: "htGYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureThermBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureThermBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureThermBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYAStone(on root: SCNNode) {
        if root.childNode(withName: "htGYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureThermBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYASoil(on root: SCNNode) {
        if root.childNode(withName: "htGYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureThermBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYACloth(on root: SCNNode) {
        if root.childNode(withName: "htGYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureThermBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYABase(on root: SCNNode) {
        if root.childNode(withName: "htGYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureThermBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureThermBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureThermBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
