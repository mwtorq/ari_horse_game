import SceneKit
import UIKit

/// Soft HT SoftStirrupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRjwBlooms(on: root)
        addRjwStems(on: root)
        addRjwLeaves(on: root)
        addRjwBees(on: root)
        addRjwDew(on: root)
        addRjwGrass(on: root)
        addRjwButterfly(on: root)
        addRjwStone(on: root)
        addRjwSoil(on: root)
        addRjwCloth(on: root)
        addRjwBase(on: root)
        addRjwShadow(on: root)
        polishSoftStirrupMossCrestMaterials(on: root)
    }

    private static func addRjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRjwStems(on root: SCNNode) {
        if root.childNode(withName: "htRjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRjwBees(on root: SCNNode) {
        if root.childNode(withName: "htRjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRjwDew(on root: SCNNode) {
        if root.childNode(withName: "htRjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRjwStone(on root: SCNNode) {
        if root.childNode(withName: "htRjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRjwBase(on root: SCNNode) {
        if root.childNode(withName: "htRjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
