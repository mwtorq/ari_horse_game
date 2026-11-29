import SceneKit
import UIKit

/// Soft HT SoftPhenylbutazoneVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhenylbutazoneVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHOBlooms(on: root)
        addGHOStems(on: root)
        addGHOLeaves(on: root)
        addGHOBees(on: root)
        addGHODew(on: root)
        addGHOGrass(on: root)
        addGHOButterfly(on: root)
        addGHOStone(on: root)
        addGHOSoil(on: root)
        addGHOCloth(on: root)
        addGHOBase(on: root)
        addGHOShadow(on: root)
        polishSoftPhenylbutazoneVialMossCrestMaterials(on: root)
    }

    private static func addGHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhenylbutazoneVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHOStems(on root: SCNNode) {
        if root.childNode(withName: "htGHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhenylbutazoneVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhenylbutazoneVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHOBees(on root: SCNNode) {
        if root.childNode(withName: "htGHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhenylbutazoneVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHODew(on root: SCNNode) {
        if root.childNode(withName: "htGHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhenylbutazoneVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhenylbutazoneVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhenylbutazoneVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHOStone(on root: SCNNode) {
        if root.childNode(withName: "htGHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhenylbutazoneVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhenylbutazoneVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhenylbutazoneVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHOBase(on root: SCNNode) {
        if root.childNode(withName: "htGHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhenylbutazoneVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPhenylbutazoneVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhenylbutazoneVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
