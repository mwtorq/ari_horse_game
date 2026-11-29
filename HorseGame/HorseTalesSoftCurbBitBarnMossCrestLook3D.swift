import SceneKit
import UIKit

/// Soft HT SoftCurbBitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurbBitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIGBlooms(on: root)
        addFIGStems(on: root)
        addFIGLeaves(on: root)
        addFIGBees(on: root)
        addFIGDew(on: root)
        addFIGGrass(on: root)
        addFIGButterfly(on: root)
        addFIGStone(on: root)
        addFIGSoil(on: root)
        addFIGCloth(on: root)
        addFIGBase(on: root)
        addFIGShadow(on: root)
        polishSoftCurbBitBarnMossCrestMaterials(on: root)
    }

    private static func addFIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurbBitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIGStems(on root: SCNNode) {
        if root.childNode(withName: "htFIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurbBitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurbBitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIGBees(on root: SCNNode) {
        if root.childNode(withName: "htFIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurbBitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIGDew(on root: SCNNode) {
        if root.childNode(withName: "htFIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurbBitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurbBitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurbBitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIGStone(on root: SCNNode) {
        if root.childNode(withName: "htFIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurbBitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbBitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbBitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIGBase(on root: SCNNode) {
        if root.childNode(withName: "htFIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbBitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCurbBitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurbBitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
