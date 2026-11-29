import SceneKit
import UIKit

/// Soft HT SoftBlanketCoolerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketCoolerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQOBlooms(on: root)
        addHQOStems(on: root)
        addHQOLeaves(on: root)
        addHQOBees(on: root)
        addHQODew(on: root)
        addHQOGrass(on: root)
        addHQOButterfly(on: root)
        addHQOStone(on: root)
        addHQOSoil(on: root)
        addHQOCloth(on: root)
        addHQOBase(on: root)
        addHQOShadow(on: root)
        polishSoftBlanketCoolerMossCrestMaterials(on: root)
    }

    private static func addHQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketCoolerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQOStems(on root: SCNNode) {
        if root.childNode(withName: "htHQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketCoolerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketCoolerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQOBees(on root: SCNNode) {
        if root.childNode(withName: "htHQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketCoolerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQODew(on root: SCNNode) {
        if root.childNode(withName: "htHQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketCoolerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketCoolerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketCoolerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQOStone(on root: SCNNode) {
        if root.childNode(withName: "htHQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketCoolerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketCoolerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketCoolerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQOBase(on root: SCNNode) {
        if root.childNode(withName: "htHQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketCoolerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketCoolerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketCoolerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
