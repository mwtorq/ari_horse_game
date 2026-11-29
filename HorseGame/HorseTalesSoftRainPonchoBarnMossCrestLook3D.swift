import SceneKit
import UIKit

/// Soft HT SoftRainPonchoBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainPonchoBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWEBlooms(on: root)
        addFWEStems(on: root)
        addFWELeaves(on: root)
        addFWEBees(on: root)
        addFWEDew(on: root)
        addFWEGrass(on: root)
        addFWEButterfly(on: root)
        addFWEStone(on: root)
        addFWESoil(on: root)
        addFWECloth(on: root)
        addFWEBase(on: root)
        addFWEShadow(on: root)
        polishSoftRainPonchoBarnMossCrestMaterials(on: root)
    }

    private static func addFWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainPonchoBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWEStems(on root: SCNNode) {
        if root.childNode(withName: "htFWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainPonchoBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainPonchoBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWEBees(on root: SCNNode) {
        if root.childNode(withName: "htFWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainPonchoBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWEDew(on root: SCNNode) {
        if root.childNode(withName: "htFWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainPonchoBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainPonchoBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainPonchoBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWEStone(on root: SCNNode) {
        if root.childNode(withName: "htFWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainPonchoBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWESoil(on root: SCNNode) {
        if root.childNode(withName: "htFWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainPonchoBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWECloth(on root: SCNNode) {
        if root.childNode(withName: "htFWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainPonchoBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWEBase(on root: SCNNode) {
        if root.childNode(withName: "htFWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainPonchoBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRainPonchoBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainPonchoBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
