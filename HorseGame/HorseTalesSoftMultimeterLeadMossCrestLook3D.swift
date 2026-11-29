import SceneKit
import UIKit

/// Soft HT SoftMultimeterLeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMultimeterLeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDGBlooms(on: root)
        addEDGStems(on: root)
        addEDGLeaves(on: root)
        addEDGBees(on: root)
        addEDGDew(on: root)
        addEDGGrass(on: root)
        addEDGButterfly(on: root)
        addEDGStone(on: root)
        addEDGSoil(on: root)
        addEDGCloth(on: root)
        addEDGBase(on: root)
        addEDGShadow(on: root)
        polishSoftMultimeterLeadMossCrestMaterials(on: root)
    }

    private static func addEDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMultimeterLeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDGStems(on root: SCNNode) {
        if root.childNode(withName: "htEDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMultimeterLeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMultimeterLeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDGBees(on root: SCNNode) {
        if root.childNode(withName: "htEDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMultimeterLeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDGDew(on root: SCNNode) {
        if root.childNode(withName: "htEDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMultimeterLeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMultimeterLeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMultimeterLeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDGStone(on root: SCNNode) {
        if root.childNode(withName: "htEDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMultimeterLeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMultimeterLeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMultimeterLeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDGBase(on root: SCNNode) {
        if root.childNode(withName: "htEDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMultimeterLeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMultimeterLeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMultimeterLeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
