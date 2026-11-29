import SceneKit
import UIKit

/// Soft HT SoftWashRackSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGFBlooms(on: root)
        addHGFStems(on: root)
        addHGFLeaves(on: root)
        addHGFBees(on: root)
        addHGFDew(on: root)
        addHGFGrass(on: root)
        addHGFButterfly(on: root)
        addHGFStone(on: root)
        addHGFSoil(on: root)
        addHGFCloth(on: root)
        addHGFBase(on: root)
        addHGFShadow(on: root)
        polishSoftWashRackSignMossCrestMaterials(on: root)
    }

    private static func addHGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGFStems(on root: SCNNode) {
        if root.childNode(withName: "htHGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGFBees(on root: SCNNode) {
        if root.childNode(withName: "htHGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGFDew(on root: SCNNode) {
        if root.childNode(withName: "htHGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGFStone(on root: SCNNode) {
        if root.childNode(withName: "htHGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGFBase(on root: SCNNode) {
        if root.childNode(withName: "htHGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
