import SceneKit
import UIKit

/// Soft HT SoftBitternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNauBlooms(on: root)
        addNauStems(on: root)
        addNauLeaves(on: root)
        addNauBees(on: root)
        addNauDew(on: root)
        addNauGrass(on: root)
        addNauButterfly(on: root)
        addNauStone(on: root)
        addNauSoil(on: root)
        addNauCloth(on: root)
        addNauBase(on: root)
        addNauShadow(on: root)
        polishSoftBitternMossCrestMaterials(on: root)
    }

    private static func addNauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNauStems(on root: SCNNode) {
        if root.childNode(withName: "htNauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNauBees(on root: SCNNode) {
        if root.childNode(withName: "htNauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNauDew(on root: SCNNode) {
        if root.childNode(withName: "htNauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNauGrass(on root: SCNNode) {
        if root.childNode(withName: "htNauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNauStone(on root: SCNNode) {
        if root.childNode(withName: "htNauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNauSoil(on root: SCNNode) {
        if root.childNode(withName: "htNauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNauCloth(on root: SCNNode) {
        if root.childNode(withName: "htNauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNauBase(on root: SCNNode) {
        if root.childNode(withName: "htNauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNauShadow(on root: SCNNode) {
        if root.childNode(withName: "htNauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNauShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
