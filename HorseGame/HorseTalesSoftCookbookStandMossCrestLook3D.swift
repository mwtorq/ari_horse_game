import SceneKit
import UIKit

/// Soft HT SoftCookbookStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCookbookStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVFBlooms(on: root)
        addDVFStems(on: root)
        addDVFLeaves(on: root)
        addDVFBees(on: root)
        addDVFDew(on: root)
        addDVFGrass(on: root)
        addDVFButterfly(on: root)
        addDVFStone(on: root)
        addDVFSoil(on: root)
        addDVFCloth(on: root)
        addDVFBase(on: root)
        addDVFShadow(on: root)
        polishSoftCookbookStandMossCrestMaterials(on: root)
    }

    private static func addDVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCookbookStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVFStems(on root: SCNNode) {
        if root.childNode(withName: "htDVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCookbookStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCookbookStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVFBees(on root: SCNNode) {
        if root.childNode(withName: "htDVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCookbookStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVFDew(on root: SCNNode) {
        if root.childNode(withName: "htDVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCookbookStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCookbookStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCookbookStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVFStone(on root: SCNNode) {
        if root.childNode(withName: "htDVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCookbookStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCookbookStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCookbookStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVFBase(on root: SCNNode) {
        if root.childNode(withName: "htDVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCookbookStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCookbookStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCookbookStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
