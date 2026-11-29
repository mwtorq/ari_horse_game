import SceneKit
import UIKit

/// Soft HT SoftGearOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGearOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTCBlooms(on: root)
        addCTCStems(on: root)
        addCTCLeaves(on: root)
        addCTCBees(on: root)
        addCTCDew(on: root)
        addCTCGrass(on: root)
        addCTCButterfly(on: root)
        addCTCStone(on: root)
        addCTCSoil(on: root)
        addCTCCloth(on: root)
        addCTCBase(on: root)
        addCTCShadow(on: root)
        polishSoftGearOilMossCrestMaterials(on: root)
    }

    private static func addCTCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGearOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTCStems(on root: SCNNode) {
        if root.childNode(withName: "htCTCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGearOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGearOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTCBees(on root: SCNNode) {
        if root.childNode(withName: "htCTCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGearOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTCDew(on root: SCNNode) {
        if root.childNode(withName: "htCTCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGearOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGearOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGearOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTCStone(on root: SCNNode) {
        if root.childNode(withName: "htCTCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGearOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGearOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGearOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTCBase(on root: SCNNode) {
        if root.childNode(withName: "htCTCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGearOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGearOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGearOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
