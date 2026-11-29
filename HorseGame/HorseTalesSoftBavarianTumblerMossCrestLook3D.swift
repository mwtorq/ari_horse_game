import SceneKit
import UIKit

/// Soft HT SoftBavarianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBavarianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRYBlooms(on: root)
        addBRYStems(on: root)
        addBRYLeaves(on: root)
        addBRYBees(on: root)
        addBRYDew(on: root)
        addBRYGrass(on: root)
        addBRYButterfly(on: root)
        addBRYStone(on: root)
        addBRYSoil(on: root)
        addBRYCloth(on: root)
        addBRYBase(on: root)
        addBRYShadow(on: root)
        polishSoftBavarianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBavarianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRYStems(on root: SCNNode) {
        if root.childNode(withName: "htBRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBavarianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBavarianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRYBees(on root: SCNNode) {
        if root.childNode(withName: "htBRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBavarianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRYDew(on root: SCNNode) {
        if root.childNode(withName: "htBRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBavarianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBavarianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBavarianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRYStone(on root: SCNNode) {
        if root.childNode(withName: "htBRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBavarianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBavarianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBavarianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRYBase(on root: SCNNode) {
        if root.childNode(withName: "htBRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBavarianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBavarianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBavarianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
