import SceneKit
import UIKit

/// Soft HT SoftBobbinDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEFBlooms(on: root)
        addKEFStems(on: root)
        addKEFLeaves(on: root)
        addKEFBees(on: root)
        addKEFDew(on: root)
        addKEFGrass(on: root)
        addKEFButterfly(on: root)
        addKEFStone(on: root)
        addKEFSoil(on: root)
        addKEFCloth(on: root)
        addKEFBase(on: root)
        addKEFShadow(on: root)
        polishSoftBobbinDryBarnMossCrestMaterials(on: root)
    }

    private static func addKEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEFStems(on root: SCNNode) {
        if root.childNode(withName: "htKEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEFBees(on root: SCNNode) {
        if root.childNode(withName: "htKEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEFDew(on root: SCNNode) {
        if root.childNode(withName: "htKEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEFStone(on root: SCNNode) {
        if root.childNode(withName: "htKEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEFBase(on root: SCNNode) {
        if root.childNode(withName: "htKEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
