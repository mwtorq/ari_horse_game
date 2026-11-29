import SceneKit
import UIKit

/// Soft HT SoftWoodFillerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodFillerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGABlooms(on: root)
        addDGAStems(on: root)
        addDGALeaves(on: root)
        addDGABees(on: root)
        addDGADew(on: root)
        addDGAGrass(on: root)
        addDGAButterfly(on: root)
        addDGAStone(on: root)
        addDGASoil(on: root)
        addDGACloth(on: root)
        addDGABase(on: root)
        addDGAShadow(on: root)
        polishSoftWoodFillerMossCrestMaterials(on: root)
    }

    private static func addDGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodFillerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGAStems(on root: SCNNode) {
        if root.childNode(withName: "htDGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodFillerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodFillerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGABees(on root: SCNNode) {
        if root.childNode(withName: "htDGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodFillerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGADew(on root: SCNNode) {
        if root.childNode(withName: "htDGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodFillerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodFillerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodFillerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGAStone(on root: SCNNode) {
        if root.childNode(withName: "htDGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodFillerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGASoil(on root: SCNNode) {
        if root.childNode(withName: "htDGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodFillerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGACloth(on root: SCNNode) {
        if root.childNode(withName: "htDGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodFillerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGABase(on root: SCNNode) {
        if root.childNode(withName: "htDGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodFillerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWoodFillerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodFillerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
