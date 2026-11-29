import SceneKit
import UIKit

/// Soft HT SoftRobinShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRobinShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHFBlooms(on: root)
        addBHFStems(on: root)
        addBHFLeaves(on: root)
        addBHFBees(on: root)
        addBHFDew(on: root)
        addBHFGrass(on: root)
        addBHFButterfly(on: root)
        addBHFStone(on: root)
        addBHFSoil(on: root)
        addBHFCloth(on: root)
        addBHFBase(on: root)
        addBHFShadow(on: root)
        polishSoftRobinShelfMossCrestMaterials(on: root)
    }

    private static func addBHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRobinShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHFStems(on root: SCNNode) {
        if root.childNode(withName: "htBHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRobinShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRobinShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHFBees(on root: SCNNode) {
        if root.childNode(withName: "htBHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRobinShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHFDew(on root: SCNNode) {
        if root.childNode(withName: "htBHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRobinShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRobinShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRobinShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHFStone(on root: SCNNode) {
        if root.childNode(withName: "htBHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRobinShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRobinShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRobinShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHFBase(on root: SCNNode) {
        if root.childNode(withName: "htBHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRobinShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRobinShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRobinShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
