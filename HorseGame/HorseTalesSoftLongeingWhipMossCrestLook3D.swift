import SceneKit
import UIKit

/// Soft HT SoftLongeingWhipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLongeingWhipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXCBlooms(on: root)
        addBXCStems(on: root)
        addBXCLeaves(on: root)
        addBXCBees(on: root)
        addBXCDew(on: root)
        addBXCGrass(on: root)
        addBXCButterfly(on: root)
        addBXCStone(on: root)
        addBXCSoil(on: root)
        addBXCCloth(on: root)
        addBXCBase(on: root)
        addBXCShadow(on: root)
        polishSoftLongeingWhipMossCrestMaterials(on: root)
    }

    private static func addBXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLongeingWhipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXCStems(on root: SCNNode) {
        if root.childNode(withName: "htBXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLongeingWhipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLongeingWhipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXCBees(on root: SCNNode) {
        if root.childNode(withName: "htBXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLongeingWhipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXCDew(on root: SCNNode) {
        if root.childNode(withName: "htBXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLongeingWhipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLongeingWhipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLongeingWhipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXCStone(on root: SCNNode) {
        if root.childNode(withName: "htBXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLongeingWhipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLongeingWhipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLongeingWhipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXCBase(on root: SCNNode) {
        if root.childNode(withName: "htBXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLongeingWhipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLongeingWhipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLongeingWhipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
