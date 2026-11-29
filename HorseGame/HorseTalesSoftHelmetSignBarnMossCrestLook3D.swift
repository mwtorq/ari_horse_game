import SceneKit
import UIKit

/// Soft HT SoftHelmetSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDFBlooms(on: root)
        addIDFStems(on: root)
        addIDFLeaves(on: root)
        addIDFBees(on: root)
        addIDFDew(on: root)
        addIDFGrass(on: root)
        addIDFButterfly(on: root)
        addIDFStone(on: root)
        addIDFSoil(on: root)
        addIDFCloth(on: root)
        addIDFBase(on: root)
        addIDFShadow(on: root)
        polishSoftHelmetSignBarnMossCrestMaterials(on: root)
    }

    private static func addIDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDFStems(on root: SCNNode) {
        if root.childNode(withName: "htIDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDFBees(on root: SCNNode) {
        if root.childNode(withName: "htIDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDFDew(on root: SCNNode) {
        if root.childNode(withName: "htIDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDFStone(on root: SCNNode) {
        if root.childNode(withName: "htIDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDFBase(on root: SCNNode) {
        if root.childNode(withName: "htIDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
