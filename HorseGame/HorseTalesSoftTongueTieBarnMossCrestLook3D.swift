import SceneKit
import UIKit

/// Soft HT SoftTongueTieBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongueTieBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKFBlooms(on: root)
        addGKFStems(on: root)
        addGKFLeaves(on: root)
        addGKFBees(on: root)
        addGKFDew(on: root)
        addGKFGrass(on: root)
        addGKFButterfly(on: root)
        addGKFStone(on: root)
        addGKFSoil(on: root)
        addGKFCloth(on: root)
        addGKFBase(on: root)
        addGKFShadow(on: root)
        polishSoftTongueTieBarnMossCrestMaterials(on: root)
    }

    private static func addGKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongueTieBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKFStems(on root: SCNNode) {
        if root.childNode(withName: "htGKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongueTieBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongueTieBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKFBees(on root: SCNNode) {
        if root.childNode(withName: "htGKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongueTieBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKFDew(on root: SCNNode) {
        if root.childNode(withName: "htGKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongueTieBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongueTieBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongueTieBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKFStone(on root: SCNNode) {
        if root.childNode(withName: "htGKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongueTieBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongueTieBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongueTieBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKFBase(on root: SCNNode) {
        if root.childNode(withName: "htGKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongueTieBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTongueTieBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongueTieBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
