import SceneKit
import UIKit

/// Soft HT SoftMagneticBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagneticBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCGBlooms(on: root)
        addFCGStems(on: root)
        addFCGLeaves(on: root)
        addFCGBees(on: root)
        addFCGDew(on: root)
        addFCGGrass(on: root)
        addFCGButterfly(on: root)
        addFCGStone(on: root)
        addFCGSoil(on: root)
        addFCGCloth(on: root)
        addFCGBase(on: root)
        addFCGShadow(on: root)
        polishSoftMagneticBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagneticBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCGStems(on root: SCNNode) {
        if root.childNode(withName: "htFCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagneticBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagneticBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCGBees(on root: SCNNode) {
        if root.childNode(withName: "htFCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagneticBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCGDew(on root: SCNNode) {
        if root.childNode(withName: "htFCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagneticBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagneticBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagneticBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCGStone(on root: SCNNode) {
        if root.childNode(withName: "htFCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagneticBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCGBase(on root: SCNNode) {
        if root.childNode(withName: "htFCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagneticBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
