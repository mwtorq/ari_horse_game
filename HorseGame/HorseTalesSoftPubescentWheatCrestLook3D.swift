import SceneKit
import UIKit

/// Soft HT SoftPubescentWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPubescentWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbwBlooms(on: root)
        addPbwStems(on: root)
        addPbwLeaves(on: root)
        addPbwBees(on: root)
        addPbwDew(on: root)
        addPbwGrass(on: root)
        addPbwButterfly(on: root)
        addPbwStone(on: root)
        addPbwSoil(on: root)
        addPbwCloth(on: root)
        addPbwBase(on: root)
        addPbwShadow(on: root)
        polishSoftPubescentWheatCrestMaterials(on: root)
    }

    private static func addPbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPubescentWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbwStems(on root: SCNNode) {
        if root.childNode(withName: "htPbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPubescentWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPubescentWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbwBees(on root: SCNNode) {
        if root.childNode(withName: "htPbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPubescentWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbwDew(on root: SCNNode) {
        if root.childNode(withName: "htPbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPubescentWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPubescentWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPubescentWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbwStone(on root: SCNNode) {
        if root.childNode(withName: "htPbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPubescentWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPubescentWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPubescentWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbwBase(on root: SCNNode) {
        if root.childNode(withName: "htPbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPubescentWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPubescentWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPubescentWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
