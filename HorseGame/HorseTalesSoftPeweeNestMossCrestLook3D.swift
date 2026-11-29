import SceneKit
import UIKit

/// Soft HT SoftPeweeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeweeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIFBlooms(on: root)
        addBIFStems(on: root)
        addBIFLeaves(on: root)
        addBIFBees(on: root)
        addBIFDew(on: root)
        addBIFGrass(on: root)
        addBIFButterfly(on: root)
        addBIFStone(on: root)
        addBIFSoil(on: root)
        addBIFCloth(on: root)
        addBIFBase(on: root)
        addBIFShadow(on: root)
        polishSoftPeweeNestMossCrestMaterials(on: root)
    }

    private static func addBIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeweeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIFStems(on root: SCNNode) {
        if root.childNode(withName: "htBIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeweeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeweeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIFBees(on root: SCNNode) {
        if root.childNode(withName: "htBIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeweeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIFDew(on root: SCNNode) {
        if root.childNode(withName: "htBIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeweeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeweeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeweeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIFStone(on root: SCNNode) {
        if root.childNode(withName: "htBIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeweeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeweeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeweeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIFBase(on root: SCNNode) {
        if root.childNode(withName: "htBIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeweeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeweeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeweeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
