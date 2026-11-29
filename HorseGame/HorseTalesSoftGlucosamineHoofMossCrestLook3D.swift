import SceneKit
import UIKit

/// Soft HT SoftGlucosamineHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlucosamineHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEOBlooms(on: root)
        addFEOStems(on: root)
        addFEOLeaves(on: root)
        addFEOBees(on: root)
        addFEODew(on: root)
        addFEOGrass(on: root)
        addFEOButterfly(on: root)
        addFEOStone(on: root)
        addFEOSoil(on: root)
        addFEOCloth(on: root)
        addFEOBase(on: root)
        addFEOShadow(on: root)
        polishSoftGlucosamineHoofMossCrestMaterials(on: root)
    }

    private static func addFEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlucosamineHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEOStems(on root: SCNNode) {
        if root.childNode(withName: "htFEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlucosamineHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlucosamineHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEOBees(on root: SCNNode) {
        if root.childNode(withName: "htFEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlucosamineHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEODew(on root: SCNNode) {
        if root.childNode(withName: "htFEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlucosamineHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlucosamineHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlucosamineHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEOStone(on root: SCNNode) {
        if root.childNode(withName: "htFEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlucosamineHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlucosamineHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlucosamineHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEOBase(on root: SCNNode) {
        if root.childNode(withName: "htFEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlucosamineHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlucosamineHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlucosamineHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
