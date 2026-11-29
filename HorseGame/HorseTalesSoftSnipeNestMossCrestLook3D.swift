import SceneKit
import UIKit

/// Soft HT SoftSnipeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnipeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLCBlooms(on: root)
        addBLCStems(on: root)
        addBLCLeaves(on: root)
        addBLCBees(on: root)
        addBLCDew(on: root)
        addBLCGrass(on: root)
        addBLCButterfly(on: root)
        addBLCStone(on: root)
        addBLCSoil(on: root)
        addBLCCloth(on: root)
        addBLCBase(on: root)
        addBLCShadow(on: root)
        polishSoftSnipeNestMossCrestMaterials(on: root)
    }

    private static func addBLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnipeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLCStems(on root: SCNNode) {
        if root.childNode(withName: "htBLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnipeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnipeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLCBees(on root: SCNNode) {
        if root.childNode(withName: "htBLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnipeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLCDew(on root: SCNNode) {
        if root.childNode(withName: "htBLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnipeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnipeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnipeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLCStone(on root: SCNNode) {
        if root.childNode(withName: "htBLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnipeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnipeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnipeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLCBase(on root: SCNNode) {
        if root.childNode(withName: "htBLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnipeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnipeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnipeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
