import SceneKit
import UIKit

/// Soft HT SoftDoubleStickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoubleStickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHFBlooms(on: root)
        addDHFStems(on: root)
        addDHFLeaves(on: root)
        addDHFBees(on: root)
        addDHFDew(on: root)
        addDHFGrass(on: root)
        addDHFButterfly(on: root)
        addDHFStone(on: root)
        addDHFSoil(on: root)
        addDHFCloth(on: root)
        addDHFBase(on: root)
        addDHFShadow(on: root)
        polishSoftDoubleStickMossCrestMaterials(on: root)
    }

    private static func addDHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoubleStickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHFStems(on root: SCNNode) {
        if root.childNode(withName: "htDHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoubleStickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoubleStickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHFBees(on root: SCNNode) {
        if root.childNode(withName: "htDHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoubleStickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHFDew(on root: SCNNode) {
        if root.childNode(withName: "htDHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoubleStickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoubleStickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoubleStickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHFStone(on root: SCNNode) {
        if root.childNode(withName: "htDHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoubleStickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubleStickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubleStickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHFBase(on root: SCNNode) {
        if root.childNode(withName: "htDHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubleStickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDoubleStickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoubleStickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
