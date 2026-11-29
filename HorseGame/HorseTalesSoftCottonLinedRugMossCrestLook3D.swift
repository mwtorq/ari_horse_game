import SceneKit
import UIKit

/// Soft HT SoftCottonLinedRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottonLinedRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHQBlooms(on: root)
        addFHQStems(on: root)
        addFHQLeaves(on: root)
        addFHQBees(on: root)
        addFHQDew(on: root)
        addFHQGrass(on: root)
        addFHQButterfly(on: root)
        addFHQStone(on: root)
        addFHQSoil(on: root)
        addFHQCloth(on: root)
        addFHQBase(on: root)
        addFHQShadow(on: root)
        polishSoftCottonLinedRugMossCrestMaterials(on: root)
    }

    private static func addFHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottonLinedRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHQStems(on root: SCNNode) {
        if root.childNode(withName: "htFHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottonLinedRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottonLinedRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHQBees(on root: SCNNode) {
        if root.childNode(withName: "htFHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottonLinedRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHQDew(on root: SCNNode) {
        if root.childNode(withName: "htFHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottonLinedRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottonLinedRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottonLinedRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHQStone(on root: SCNNode) {
        if root.childNode(withName: "htFHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottonLinedRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonLinedRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonLinedRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHQBase(on root: SCNNode) {
        if root.childNode(withName: "htFHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonLinedRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCottonLinedRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottonLinedRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
