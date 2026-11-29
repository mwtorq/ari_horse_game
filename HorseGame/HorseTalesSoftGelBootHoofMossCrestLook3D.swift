import SceneKit
import UIKit

/// Soft HT SoftGelBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGelBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCFBlooms(on: root)
        addFCFStems(on: root)
        addFCFLeaves(on: root)
        addFCFBees(on: root)
        addFCFDew(on: root)
        addFCFGrass(on: root)
        addFCFButterfly(on: root)
        addFCFStone(on: root)
        addFCFSoil(on: root)
        addFCFCloth(on: root)
        addFCFBase(on: root)
        addFCFShadow(on: root)
        polishSoftGelBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGelBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCFStems(on root: SCNNode) {
        if root.childNode(withName: "htFCFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGelBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGelBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCFBees(on root: SCNNode) {
        if root.childNode(withName: "htFCFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGelBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCFDew(on root: SCNNode) {
        if root.childNode(withName: "htFCFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGelBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGelBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGelBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCFStone(on root: SCNNode) {
        if root.childNode(withName: "htFCFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGelBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGelBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGelBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCFBase(on root: SCNNode) {
        if root.childNode(withName: "htFCFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGelBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGelBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGelBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
