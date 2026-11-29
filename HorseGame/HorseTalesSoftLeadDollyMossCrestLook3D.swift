import SceneKit
import UIKit

/// Soft HT SoftLeadDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUFBlooms(on: root)
        addEUFStems(on: root)
        addEUFLeaves(on: root)
        addEUFBees(on: root)
        addEUFDew(on: root)
        addEUFGrass(on: root)
        addEUFButterfly(on: root)
        addEUFStone(on: root)
        addEUFSoil(on: root)
        addEUFCloth(on: root)
        addEUFBase(on: root)
        addEUFShadow(on: root)
        polishSoftLeadDollyMossCrestMaterials(on: root)
    }

    private static func addEUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUFStems(on root: SCNNode) {
        if root.childNode(withName: "htEUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUFBees(on root: SCNNode) {
        if root.childNode(withName: "htEUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUFDew(on root: SCNNode) {
        if root.childNode(withName: "htEUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUFStone(on root: SCNNode) {
        if root.childNode(withName: "htEUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUFBase(on root: SCNNode) {
        if root.childNode(withName: "htEUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeadDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
