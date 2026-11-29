import SceneKit
import UIKit

/// Soft HT SoftTubeBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRFBlooms(on: root)
        addJRFStems(on: root)
        addJRFLeaves(on: root)
        addJRFBees(on: root)
        addJRFDew(on: root)
        addJRFGrass(on: root)
        addJRFButterfly(on: root)
        addJRFStone(on: root)
        addJRFSoil(on: root)
        addJRFCloth(on: root)
        addJRFBase(on: root)
        addJRFShadow(on: root)
        polishSoftTubeBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRFStems(on root: SCNNode) {
        if root.childNode(withName: "htJRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRFBees(on root: SCNNode) {
        if root.childNode(withName: "htJRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRFDew(on root: SCNNode) {
        if root.childNode(withName: "htJRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRFStone(on root: SCNNode) {
        if root.childNode(withName: "htJRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRFBase(on root: SCNNode) {
        if root.childNode(withName: "htJRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTubeBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
