import SceneKit
import UIKit

/// Soft HT SoftChalkBlockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalkBlockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSZBlooms(on: root)
        addFSZStems(on: root)
        addFSZLeaves(on: root)
        addFSZBees(on: root)
        addFSZDew(on: root)
        addFSZGrass(on: root)
        addFSZButterfly(on: root)
        addFSZStone(on: root)
        addFSZSoil(on: root)
        addFSZCloth(on: root)
        addFSZBase(on: root)
        addFSZShadow(on: root)
        polishSoftChalkBlockBarnMossCrestMaterials(on: root)
    }

    private static func addFSZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalkBlockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSZStems(on root: SCNNode) {
        if root.childNode(withName: "htFSZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalkBlockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalkBlockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSZBees(on root: SCNNode) {
        if root.childNode(withName: "htFSZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalkBlockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSZDew(on root: SCNNode) {
        if root.childNode(withName: "htFSZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalkBlockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalkBlockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalkBlockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSZStone(on root: SCNNode) {
        if root.childNode(withName: "htFSZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalkBlockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChalkBlockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChalkBlockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSZBase(on root: SCNNode) {
        if root.childNode(withName: "htFSZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChalkBlockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChalkBlockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalkBlockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
