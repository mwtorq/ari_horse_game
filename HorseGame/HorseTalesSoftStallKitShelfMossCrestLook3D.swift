import SceneKit
import UIKit

/// Soft HT SoftStallKitShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJRBlooms(on: root)
        addHJRStems(on: root)
        addHJRLeaves(on: root)
        addHJRBees(on: root)
        addHJRDew(on: root)
        addHJRGrass(on: root)
        addHJRButterfly(on: root)
        addHJRStone(on: root)
        addHJRSoil(on: root)
        addHJRCloth(on: root)
        addHJRBase(on: root)
        addHJRShadow(on: root)
        polishSoftStallKitShelfMossCrestMaterials(on: root)
    }

    private static func addHJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJRStems(on root: SCNNode) {
        if root.childNode(withName: "htHJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJRBees(on root: SCNNode) {
        if root.childNode(withName: "htHJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJRDew(on root: SCNNode) {
        if root.childNode(withName: "htHJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJRStone(on root: SCNNode) {
        if root.childNode(withName: "htHJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJRBase(on root: SCNNode) {
        if root.childNode(withName: "htHJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
