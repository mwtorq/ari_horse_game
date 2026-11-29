import SceneKit
import UIKit

/// Soft HT SoftCrimpedWireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrimpedWireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJOBlooms(on: root)
        addDJOStems(on: root)
        addDJOLeaves(on: root)
        addDJOBees(on: root)
        addDJODew(on: root)
        addDJOGrass(on: root)
        addDJOButterfly(on: root)
        addDJOStone(on: root)
        addDJOSoil(on: root)
        addDJOCloth(on: root)
        addDJOBase(on: root)
        addDJOShadow(on: root)
        polishSoftCrimpedWireMossCrestMaterials(on: root)
    }

    private static func addDJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrimpedWireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJOStems(on root: SCNNode) {
        if root.childNode(withName: "htDJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrimpedWireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrimpedWireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJOBees(on root: SCNNode) {
        if root.childNode(withName: "htDJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrimpedWireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJODew(on root: SCNNode) {
        if root.childNode(withName: "htDJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrimpedWireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrimpedWireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrimpedWireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJOStone(on root: SCNNode) {
        if root.childNode(withName: "htDJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrimpedWireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimpedWireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimpedWireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJOBase(on root: SCNNode) {
        if root.childNode(withName: "htDJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimpedWireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimpedWireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrimpedWireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
