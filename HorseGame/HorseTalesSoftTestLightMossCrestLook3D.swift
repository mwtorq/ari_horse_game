import SceneKit
import UIKit

/// Soft HT SoftTestLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTestLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDFBlooms(on: root)
        addEDFStems(on: root)
        addEDFLeaves(on: root)
        addEDFBees(on: root)
        addEDFDew(on: root)
        addEDFGrass(on: root)
        addEDFButterfly(on: root)
        addEDFStone(on: root)
        addEDFSoil(on: root)
        addEDFCloth(on: root)
        addEDFBase(on: root)
        addEDFShadow(on: root)
        polishSoftTestLightMossCrestMaterials(on: root)
    }

    private static func addEDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTestLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDFStems(on root: SCNNode) {
        if root.childNode(withName: "htEDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTestLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTestLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDFBees(on root: SCNNode) {
        if root.childNode(withName: "htEDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTestLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDFDew(on root: SCNNode) {
        if root.childNode(withName: "htEDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTestLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTestLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTestLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDFStone(on root: SCNNode) {
        if root.childNode(withName: "htEDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTestLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTestLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTestLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDFBase(on root: SCNNode) {
        if root.childNode(withName: "htEDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTestLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTestLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTestLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
