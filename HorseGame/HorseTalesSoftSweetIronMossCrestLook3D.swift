import SceneKit
import UIKit

/// Soft HT SoftSweetIronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweetIronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXFBlooms(on: root)
        addAXFStems(on: root)
        addAXFLeaves(on: root)
        addAXFBees(on: root)
        addAXFDew(on: root)
        addAXFGrass(on: root)
        addAXFButterfly(on: root)
        addAXFStone(on: root)
        addAXFSoil(on: root)
        addAXFCloth(on: root)
        addAXFBase(on: root)
        addAXFShadow(on: root)
        polishSoftSweetIronMossCrestMaterials(on: root)
    }

    private static func addAXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweetIronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXFStems(on root: SCNNode) {
        if root.childNode(withName: "htAXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweetIronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweetIronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXFBees(on root: SCNNode) {
        if root.childNode(withName: "htAXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweetIronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXFDew(on root: SCNNode) {
        if root.childNode(withName: "htAXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweetIronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweetIronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweetIronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXFStone(on root: SCNNode) {
        if root.childNode(withName: "htAXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweetIronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweetIronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweetIronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXFBase(on root: SCNNode) {
        if root.childNode(withName: "htAXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweetIronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweetIronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweetIronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
