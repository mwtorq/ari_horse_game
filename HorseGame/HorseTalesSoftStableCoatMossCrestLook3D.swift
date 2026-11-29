import SceneKit
import UIKit

/// Soft HT SoftStableCoatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableCoatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRRBlooms(on: root)
        addGRRStems(on: root)
        addGRRLeaves(on: root)
        addGRRBees(on: root)
        addGRRDew(on: root)
        addGRRGrass(on: root)
        addGRRButterfly(on: root)
        addGRRStone(on: root)
        addGRRSoil(on: root)
        addGRRCloth(on: root)
        addGRRBase(on: root)
        addGRRShadow(on: root)
        polishSoftStableCoatMossCrestMaterials(on: root)
    }

    private static func addGRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableCoatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRRStems(on root: SCNNode) {
        if root.childNode(withName: "htGRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableCoatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableCoatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRRBees(on root: SCNNode) {
        if root.childNode(withName: "htGRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableCoatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRRDew(on root: SCNNode) {
        if root.childNode(withName: "htGRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableCoatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableCoatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableCoatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRRStone(on root: SCNNode) {
        if root.childNode(withName: "htGRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableCoatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableCoatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableCoatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRRBase(on root: SCNNode) {
        if root.childNode(withName: "htGRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableCoatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableCoatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableCoatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
