import SceneKit
import UIKit

/// Soft HT SoftRimLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIFBlooms(on: root)
        addKIFStems(on: root)
        addKIFLeaves(on: root)
        addKIFBees(on: root)
        addKIFDew(on: root)
        addKIFGrass(on: root)
        addKIFButterfly(on: root)
        addKIFStone(on: root)
        addKIFSoil(on: root)
        addKIFCloth(on: root)
        addKIFBase(on: root)
        addKIFShadow(on: root)
        polishSoftRimLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIFStems(on root: SCNNode) {
        if root.childNode(withName: "htKIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIFBees(on root: SCNNode) {
        if root.childNode(withName: "htKIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIFDew(on root: SCNNode) {
        if root.childNode(withName: "htKIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIFStone(on root: SCNNode) {
        if root.childNode(withName: "htKIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIFBase(on root: SCNNode) {
        if root.childNode(withName: "htKIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
