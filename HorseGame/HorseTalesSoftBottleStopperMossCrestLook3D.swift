import SceneKit
import UIKit

/// Soft HT SoftBottleStopperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBottleStopperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXZBlooms(on: root)
        addDXZStems(on: root)
        addDXZLeaves(on: root)
        addDXZBees(on: root)
        addDXZDew(on: root)
        addDXZGrass(on: root)
        addDXZButterfly(on: root)
        addDXZStone(on: root)
        addDXZSoil(on: root)
        addDXZCloth(on: root)
        addDXZBase(on: root)
        addDXZShadow(on: root)
        polishSoftBottleStopperMossCrestMaterials(on: root)
    }

    private static func addDXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBottleStopperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXZStems(on root: SCNNode) {
        if root.childNode(withName: "htDXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBottleStopperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBottleStopperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXZBees(on root: SCNNode) {
        if root.childNode(withName: "htDXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBottleStopperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXZDew(on root: SCNNode) {
        if root.childNode(withName: "htDXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBottleStopperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBottleStopperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBottleStopperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXZStone(on root: SCNNode) {
        if root.childNode(withName: "htDXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBottleStopperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBottleStopperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBottleStopperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXZBase(on root: SCNNode) {
        if root.childNode(withName: "htDXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBottleStopperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBottleStopperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBottleStopperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
