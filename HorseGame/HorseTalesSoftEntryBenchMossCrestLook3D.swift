import SceneKit
import UIKit

/// Soft HT SoftEntryBenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEntryBenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAFBlooms(on: root)
        addEAFStems(on: root)
        addEAFLeaves(on: root)
        addEAFBees(on: root)
        addEAFDew(on: root)
        addEAFGrass(on: root)
        addEAFButterfly(on: root)
        addEAFStone(on: root)
        addEAFSoil(on: root)
        addEAFCloth(on: root)
        addEAFBase(on: root)
        addEAFShadow(on: root)
        polishSoftEntryBenchMossCrestMaterials(on: root)
    }

    private static func addEAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEntryBenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAFStems(on root: SCNNode) {
        if root.childNode(withName: "htEAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEntryBenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEntryBenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAFBees(on root: SCNNode) {
        if root.childNode(withName: "htEAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEntryBenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAFDew(on root: SCNNode) {
        if root.childNode(withName: "htEAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEntryBenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEntryBenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEntryBenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAFStone(on root: SCNNode) {
        if root.childNode(withName: "htEAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEntryBenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEntryBenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEntryBenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAFBase(on root: SCNNode) {
        if root.childNode(withName: "htEAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEntryBenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEntryBenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEntryBenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
