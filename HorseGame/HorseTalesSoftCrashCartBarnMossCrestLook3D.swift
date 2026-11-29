import SceneKit
import UIKit

/// Soft HT SoftCrashCartBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrashCartBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJRBlooms(on: root)
        addGJRStems(on: root)
        addGJRLeaves(on: root)
        addGJRBees(on: root)
        addGJRDew(on: root)
        addGJRGrass(on: root)
        addGJRButterfly(on: root)
        addGJRStone(on: root)
        addGJRSoil(on: root)
        addGJRCloth(on: root)
        addGJRBase(on: root)
        addGJRShadow(on: root)
        polishSoftCrashCartBarnMossCrestMaterials(on: root)
    }

    private static func addGJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrashCartBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJRStems(on root: SCNNode) {
        if root.childNode(withName: "htGJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrashCartBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrashCartBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJRBees(on root: SCNNode) {
        if root.childNode(withName: "htGJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrashCartBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJRDew(on root: SCNNode) {
        if root.childNode(withName: "htGJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrashCartBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrashCartBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrashCartBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJRStone(on root: SCNNode) {
        if root.childNode(withName: "htGJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrashCartBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrashCartBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrashCartBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJRBase(on root: SCNNode) {
        if root.childNode(withName: "htGJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrashCartBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrashCartBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrashCartBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
