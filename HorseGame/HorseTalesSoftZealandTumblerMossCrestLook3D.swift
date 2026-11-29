import SceneKit
import UIKit

/// Soft HT SoftZealandTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZealandTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSGBlooms(on: root)
        addBSGStems(on: root)
        addBSGLeaves(on: root)
        addBSGBees(on: root)
        addBSGDew(on: root)
        addBSGGrass(on: root)
        addBSGButterfly(on: root)
        addBSGStone(on: root)
        addBSGSoil(on: root)
        addBSGCloth(on: root)
        addBSGBase(on: root)
        addBSGShadow(on: root)
        polishSoftZealandTumblerMossCrestMaterials(on: root)
    }

    private static func addBSGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softZealandTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSGStems(on root: SCNNode) {
        if root.childNode(withName: "htBSGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softZealandTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softZealandTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSGBees(on root: SCNNode) {
        if root.childNode(withName: "htBSGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softZealandTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSGDew(on root: SCNNode) {
        if root.childNode(withName: "htBSGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softZealandTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softZealandTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softZealandTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSGStone(on root: SCNNode) {
        if root.childNode(withName: "htBSGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softZealandTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZealandTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZealandTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSGBase(on root: SCNNode) {
        if root.childNode(withName: "htBSGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZealandTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZealandTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZealandTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
