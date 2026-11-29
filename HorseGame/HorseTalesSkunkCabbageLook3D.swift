import SceneKit
import UIKit

/// Soft HT SkunkCabbage accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSkunkCabbageLook3D {

    static func applyAll(on root: SCNNode) {
        addSkcBlooms(on: root)
        addSkcStems(on: root)
        addSkcLeaves(on: root)
        addSkcBees(on: root)
        addSkcDew(on: root)
        addSkcGrass(on: root)
        addSkcButterfly(on: root)
        addSkcStone(on: root)
        addSkcSoil(on: root)
        addSkcCloth(on: root)
        addSkcBase(on: root)
        addSkcShadow(on: root)
        polishSkunkCabbageMaterials(on: root)
    }

    private static func addSkcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.skunkCabbageBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.18, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkcStems(on root: SCNNode) {
        if root.childNode(withName: "htSkcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.skunkCabbageStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.09, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.skunkCabbageLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.21, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkcBees(on root: SCNNode) {
        if root.childNode(withName: "htSkcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.skunkCabbageBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.28, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkcDew(on root: SCNNode) {
        if root.childNode(withName: "htSkcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.skunkCabbageDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.1, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.skunkCabbageGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.2, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.skunkCabbageButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.34, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkcStone(on root: SCNNode) {
        if root.childNode(withName: "htSkcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.skunkCabbageStone(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.skunkCabbageSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSkcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.skunkCabbageCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSkcBase(on root: SCNNode) {
        if root.childNode(withName: "htSkcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.skunkCabbageBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSkcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkcShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.skunkCabbageShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSkunkCabbageMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
