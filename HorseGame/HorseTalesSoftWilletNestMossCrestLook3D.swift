import SceneKit
import UIKit

/// Soft HT SoftWilletNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWilletNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMFBlooms(on: root)
        addBMFStems(on: root)
        addBMFLeaves(on: root)
        addBMFBees(on: root)
        addBMFDew(on: root)
        addBMFGrass(on: root)
        addBMFButterfly(on: root)
        addBMFStone(on: root)
        addBMFSoil(on: root)
        addBMFCloth(on: root)
        addBMFBase(on: root)
        addBMFShadow(on: root)
        polishSoftWilletNestMossCrestMaterials(on: root)
    }

    private static func addBMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWilletNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMFStems(on root: SCNNode) {
        if root.childNode(withName: "htBMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWilletNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWilletNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMFBees(on root: SCNNode) {
        if root.childNode(withName: "htBMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWilletNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMFDew(on root: SCNNode) {
        if root.childNode(withName: "htBMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWilletNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWilletNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWilletNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMFStone(on root: SCNNode) {
        if root.childNode(withName: "htBMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWilletNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWilletNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWilletNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMFBase(on root: SCNNode) {
        if root.childNode(withName: "htBMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWilletNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWilletNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWilletNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
