import SceneKit
import UIKit

/// Soft HT SoftChlorhexHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChlorhexHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBFBlooms(on: root)
        addFBFStems(on: root)
        addFBFLeaves(on: root)
        addFBFBees(on: root)
        addFBFDew(on: root)
        addFBFGrass(on: root)
        addFBFButterfly(on: root)
        addFBFStone(on: root)
        addFBFSoil(on: root)
        addFBFCloth(on: root)
        addFBFBase(on: root)
        addFBFShadow(on: root)
        polishSoftChlorhexHoofMossCrestMaterials(on: root)
    }

    private static func addFBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChlorhexHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBFStems(on root: SCNNode) {
        if root.childNode(withName: "htFBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChlorhexHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChlorhexHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBFBees(on root: SCNNode) {
        if root.childNode(withName: "htFBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChlorhexHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBFDew(on root: SCNNode) {
        if root.childNode(withName: "htFBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChlorhexHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChlorhexHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChlorhexHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBFStone(on root: SCNNode) {
        if root.childNode(withName: "htFBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChlorhexHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChlorhexHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChlorhexHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBFBase(on root: SCNNode) {
        if root.childNode(withName: "htFBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChlorhexHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChlorhexHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChlorhexHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
