import SceneKit
import UIKit

/// Soft HT SoftMagpieNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagpieNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBISBlooms(on: root)
        addBISStems(on: root)
        addBISLeaves(on: root)
        addBISBees(on: root)
        addBISDew(on: root)
        addBISGrass(on: root)
        addBISButterfly(on: root)
        addBISStone(on: root)
        addBISSoil(on: root)
        addBISCloth(on: root)
        addBISBase(on: root)
        addBISShadow(on: root)
        polishSoftMagpieNestMossCrestMaterials(on: root)
    }

    private static func addBISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagpieNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBISStems(on root: SCNNode) {
        if root.childNode(withName: "htBISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagpieNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagpieNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBISBees(on root: SCNNode) {
        if root.childNode(withName: "htBISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagpieNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBISDew(on root: SCNNode) {
        if root.childNode(withName: "htBISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagpieNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBISGrass(on root: SCNNode) {
        if root.childNode(withName: "htBISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagpieNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagpieNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBISStone(on root: SCNNode) {
        if root.childNode(withName: "htBISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagpieNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBISSoil(on root: SCNNode) {
        if root.childNode(withName: "htBISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMagpieNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBISCloth(on root: SCNNode) {
        if root.childNode(withName: "htBISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMagpieNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBISBase(on root: SCNNode) {
        if root.childNode(withName: "htBISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMagpieNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBISShadow(on root: SCNNode) {
        if root.childNode(withName: "htBISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBISShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMagpieNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagpieNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
