import SceneKit
import UIKit

/// Soft HT SoftDuctTapeHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuctTapeHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBGBlooms(on: root)
        addFBGStems(on: root)
        addFBGLeaves(on: root)
        addFBGBees(on: root)
        addFBGDew(on: root)
        addFBGGrass(on: root)
        addFBGButterfly(on: root)
        addFBGStone(on: root)
        addFBGSoil(on: root)
        addFBGCloth(on: root)
        addFBGBase(on: root)
        addFBGShadow(on: root)
        polishSoftDuctTapeHoofMossCrestMaterials(on: root)
    }

    private static func addFBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuctTapeHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBGStems(on root: SCNNode) {
        if root.childNode(withName: "htFBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuctTapeHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuctTapeHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBGBees(on root: SCNNode) {
        if root.childNode(withName: "htFBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuctTapeHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBGDew(on root: SCNNode) {
        if root.childNode(withName: "htFBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuctTapeHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuctTapeHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuctTapeHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBGStone(on root: SCNNode) {
        if root.childNode(withName: "htFBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuctTapeHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDuctTapeHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDuctTapeHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBGBase(on root: SCNNode) {
        if root.childNode(withName: "htFBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDuctTapeHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDuctTapeHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuctTapeHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
