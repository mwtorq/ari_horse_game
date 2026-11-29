import SceneKit
import UIKit

/// Soft HT SoftStirrupPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXFBlooms(on: root)
        addHXFStems(on: root)
        addHXFLeaves(on: root)
        addHXFBees(on: root)
        addHXFDew(on: root)
        addHXFGrass(on: root)
        addHXFButterfly(on: root)
        addHXFStone(on: root)
        addHXFSoil(on: root)
        addHXFCloth(on: root)
        addHXFBase(on: root)
        addHXFShadow(on: root)
        polishSoftStirrupPairMossCrestMaterials(on: root)
    }

    private static func addHXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXFStems(on root: SCNNode) {
        if root.childNode(withName: "htHXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXFBees(on root: SCNNode) {
        if root.childNode(withName: "htHXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXFDew(on root: SCNNode) {
        if root.childNode(withName: "htHXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXFStone(on root: SCNNode) {
        if root.childNode(withName: "htHXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXFBase(on root: SCNNode) {
        if root.childNode(withName: "htHXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
