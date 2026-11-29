import SceneKit
import UIKit

/// Soft HT SoftBrowbandPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrowbandPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUMBlooms(on: root)
        addBUMStems(on: root)
        addBUMLeaves(on: root)
        addBUMBees(on: root)
        addBUMDew(on: root)
        addBUMGrass(on: root)
        addBUMButterfly(on: root)
        addBUMStone(on: root)
        addBUMSoil(on: root)
        addBUMCloth(on: root)
        addBUMBase(on: root)
        addBUMShadow(on: root)
        polishSoftBrowbandPadMossCrestMaterials(on: root)
    }

    private static func addBUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrowbandPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUMStems(on root: SCNNode) {
        if root.childNode(withName: "htBUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrowbandPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrowbandPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUMBees(on root: SCNNode) {
        if root.childNode(withName: "htBUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrowbandPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUMDew(on root: SCNNode) {
        if root.childNode(withName: "htBUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrowbandPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrowbandPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrowbandPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUMStone(on root: SCNNode) {
        if root.childNode(withName: "htBUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrowbandPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrowbandPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrowbandPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUMBase(on root: SCNNode) {
        if root.childNode(withName: "htBUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrowbandPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrowbandPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrowbandPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
