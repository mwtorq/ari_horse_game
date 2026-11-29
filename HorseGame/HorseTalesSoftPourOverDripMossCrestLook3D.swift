import SceneKit
import UIKit

/// Soft HT SoftPourOverDripMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPourOverDripMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWFBlooms(on: root)
        addDWFStems(on: root)
        addDWFLeaves(on: root)
        addDWFBees(on: root)
        addDWFDew(on: root)
        addDWFGrass(on: root)
        addDWFButterfly(on: root)
        addDWFStone(on: root)
        addDWFSoil(on: root)
        addDWFCloth(on: root)
        addDWFBase(on: root)
        addDWFShadow(on: root)
        polishSoftPourOverDripMossCrestMaterials(on: root)
    }

    private static func addDWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPourOverDripMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWFStems(on root: SCNNode) {
        if root.childNode(withName: "htDWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPourOverDripMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPourOverDripMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWFBees(on root: SCNNode) {
        if root.childNode(withName: "htDWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPourOverDripMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWFDew(on root: SCNNode) {
        if root.childNode(withName: "htDWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPourOverDripMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPourOverDripMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPourOverDripMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWFStone(on root: SCNNode) {
        if root.childNode(withName: "htDWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPourOverDripMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPourOverDripMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPourOverDripMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWFBase(on root: SCNNode) {
        if root.childNode(withName: "htDWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPourOverDripMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPourOverDripMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPourOverDripMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
