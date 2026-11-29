import SceneKit
import UIKit

/// Soft HT SoftCaracaraMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaracaraMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKGBlooms(on: root)
        addBKGStems(on: root)
        addBKGLeaves(on: root)
        addBKGBees(on: root)
        addBKGDew(on: root)
        addBKGGrass(on: root)
        addBKGButterfly(on: root)
        addBKGStone(on: root)
        addBKGSoil(on: root)
        addBKGCloth(on: root)
        addBKGBase(on: root)
        addBKGShadow(on: root)
        polishSoftCaracaraMossCrestMaterials(on: root)
    }

    private static func addBKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaracaraMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKGStems(on root: SCNNode) {
        if root.childNode(withName: "htBKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaracaraMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaracaraMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKGBees(on root: SCNNode) {
        if root.childNode(withName: "htBKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaracaraMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKGDew(on root: SCNNode) {
        if root.childNode(withName: "htBKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaracaraMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaracaraMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaracaraMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKGStone(on root: SCNNode) {
        if root.childNode(withName: "htBKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaracaraMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaracaraMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaracaraMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKGBase(on root: SCNNode) {
        if root.childNode(withName: "htBKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaracaraMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCaracaraMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaracaraMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
