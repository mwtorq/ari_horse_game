import SceneKit
import UIKit

/// Soft HT SoftEdgeSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKFBlooms(on: root)
        addKKFStems(on: root)
        addKKFLeaves(on: root)
        addKKFBees(on: root)
        addKKFDew(on: root)
        addKKFGrass(on: root)
        addKKFButterfly(on: root)
        addKKFStone(on: root)
        addKKFSoil(on: root)
        addKKFCloth(on: root)
        addKKFBase(on: root)
        addKKFShadow(on: root)
        polishSoftEdgeSignBarnMossCrestMaterials(on: root)
    }

    private static func addKKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKFStems(on root: SCNNode) {
        if root.childNode(withName: "htKKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKFBees(on root: SCNNode) {
        if root.childNode(withName: "htKKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKFDew(on root: SCNNode) {
        if root.childNode(withName: "htKKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKFStone(on root: SCNNode) {
        if root.childNode(withName: "htKKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKFBase(on root: SCNNode) {
        if root.childNode(withName: "htKKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
