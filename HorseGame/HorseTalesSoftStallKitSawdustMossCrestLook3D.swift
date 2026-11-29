import SceneKit
import UIKit

/// Soft HT SoftStallKitSawdustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitSawdustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJFBlooms(on: root)
        addHJFStems(on: root)
        addHJFLeaves(on: root)
        addHJFBees(on: root)
        addHJFDew(on: root)
        addHJFGrass(on: root)
        addHJFButterfly(on: root)
        addHJFStone(on: root)
        addHJFSoil(on: root)
        addHJFCloth(on: root)
        addHJFBase(on: root)
        addHJFShadow(on: root)
        polishSoftStallKitSawdustMossCrestMaterials(on: root)
    }

    private static func addHJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitSawdustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJFStems(on root: SCNNode) {
        if root.childNode(withName: "htHJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitSawdustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitSawdustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJFBees(on root: SCNNode) {
        if root.childNode(withName: "htHJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitSawdustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJFDew(on root: SCNNode) {
        if root.childNode(withName: "htHJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitSawdustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitSawdustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitSawdustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJFStone(on root: SCNNode) {
        if root.childNode(withName: "htHJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitSawdustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitSawdustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitSawdustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJFBase(on root: SCNNode) {
        if root.childNode(withName: "htHJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitSawdustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitSawdustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitSawdustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
