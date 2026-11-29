import SceneKit
import UIKit

/// Soft HT SoftIsoxsuprineHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIsoxsuprineHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEGBlooms(on: root)
        addFEGStems(on: root)
        addFEGLeaves(on: root)
        addFEGBees(on: root)
        addFEGDew(on: root)
        addFEGGrass(on: root)
        addFEGButterfly(on: root)
        addFEGStone(on: root)
        addFEGSoil(on: root)
        addFEGCloth(on: root)
        addFEGBase(on: root)
        addFEGShadow(on: root)
        polishSoftIsoxsuprineHoofMossCrestMaterials(on: root)
    }

    private static func addFEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIsoxsuprineHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEGStems(on root: SCNNode) {
        if root.childNode(withName: "htFEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIsoxsuprineHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIsoxsuprineHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEGBees(on root: SCNNode) {
        if root.childNode(withName: "htFEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIsoxsuprineHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEGDew(on root: SCNNode) {
        if root.childNode(withName: "htFEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIsoxsuprineHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIsoxsuprineHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIsoxsuprineHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEGStone(on root: SCNNode) {
        if root.childNode(withName: "htFEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIsoxsuprineHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsoxsuprineHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsoxsuprineHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEGBase(on root: SCNNode) {
        if root.childNode(withName: "htFEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsoxsuprineHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsoxsuprineHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIsoxsuprineHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
