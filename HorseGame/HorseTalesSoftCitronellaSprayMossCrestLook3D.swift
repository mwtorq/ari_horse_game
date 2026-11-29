import SceneKit
import UIKit

/// Soft HT SoftCitronellaSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCitronellaSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGFBlooms(on: root)
        addFGFStems(on: root)
        addFGFLeaves(on: root)
        addFGFBees(on: root)
        addFGFDew(on: root)
        addFGFGrass(on: root)
        addFGFButterfly(on: root)
        addFGFStone(on: root)
        addFGFSoil(on: root)
        addFGFCloth(on: root)
        addFGFBase(on: root)
        addFGFShadow(on: root)
        polishSoftCitronellaSprayMossCrestMaterials(on: root)
    }

    private static func addFGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCitronellaSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGFStems(on root: SCNNode) {
        if root.childNode(withName: "htFGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCitronellaSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCitronellaSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGFBees(on root: SCNNode) {
        if root.childNode(withName: "htFGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCitronellaSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGFDew(on root: SCNNode) {
        if root.childNode(withName: "htFGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCitronellaSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCitronellaSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCitronellaSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGFStone(on root: SCNNode) {
        if root.childNode(withName: "htFGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCitronellaSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCitronellaSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCitronellaSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGFBase(on root: SCNNode) {
        if root.childNode(withName: "htFGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCitronellaSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCitronellaSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCitronellaSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
