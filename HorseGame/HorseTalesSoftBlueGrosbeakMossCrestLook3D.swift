import SceneKit
import UIKit

/// Soft HT SoftBlueGrosbeakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueGrosbeakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJQBlooms(on: root)
        addBJQStems(on: root)
        addBJQLeaves(on: root)
        addBJQBees(on: root)
        addBJQDew(on: root)
        addBJQGrass(on: root)
        addBJQButterfly(on: root)
        addBJQStone(on: root)
        addBJQSoil(on: root)
        addBJQCloth(on: root)
        addBJQBase(on: root)
        addBJQShadow(on: root)
        polishSoftBlueGrosbeakMossCrestMaterials(on: root)
    }

    private static func addBJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueGrosbeakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJQStems(on root: SCNNode) {
        if root.childNode(withName: "htBJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueGrosbeakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueGrosbeakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJQBees(on root: SCNNode) {
        if root.childNode(withName: "htBJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueGrosbeakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJQDew(on root: SCNNode) {
        if root.childNode(withName: "htBJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueGrosbeakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueGrosbeakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueGrosbeakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJQStone(on root: SCNNode) {
        if root.childNode(withName: "htBJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueGrosbeakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGrosbeakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGrosbeakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJQBase(on root: SCNNode) {
        if root.childNode(withName: "htBJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGrosbeakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGrosbeakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueGrosbeakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
