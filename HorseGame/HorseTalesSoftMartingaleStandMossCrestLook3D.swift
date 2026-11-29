import SceneKit
import UIKit

/// Soft HT SoftMartingaleStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJGBlooms(on: root)
        addFJGStems(on: root)
        addFJGLeaves(on: root)
        addFJGBees(on: root)
        addFJGDew(on: root)
        addFJGGrass(on: root)
        addFJGButterfly(on: root)
        addFJGStone(on: root)
        addFJGSoil(on: root)
        addFJGCloth(on: root)
        addFJGBase(on: root)
        addFJGShadow(on: root)
        polishSoftMartingaleStandMossCrestMaterials(on: root)
    }

    private static func addFJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJGStems(on root: SCNNode) {
        if root.childNode(withName: "htFJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJGBees(on root: SCNNode) {
        if root.childNode(withName: "htFJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJGDew(on root: SCNNode) {
        if root.childNode(withName: "htFJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJGStone(on root: SCNNode) {
        if root.childNode(withName: "htFJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJGBase(on root: SCNNode) {
        if root.childNode(withName: "htFJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
