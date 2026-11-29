import SceneKit
import UIKit

/// Soft HT SoftWindshieldStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindshieldStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESMBlooms(on: root)
        addESMStems(on: root)
        addESMLeaves(on: root)
        addESMBees(on: root)
        addESMDew(on: root)
        addESMGrass(on: root)
        addESMButterfly(on: root)
        addESMStone(on: root)
        addESMSoil(on: root)
        addESMCloth(on: root)
        addESMBase(on: root)
        addESMShadow(on: root)
        polishSoftWindshieldStandMossCrestMaterials(on: root)
    }

    private static func addESMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindshieldStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESMStems(on root: SCNNode) {
        if root.childNode(withName: "htESMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindshieldStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindshieldStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESMBees(on root: SCNNode) {
        if root.childNode(withName: "htESMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindshieldStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESMDew(on root: SCNNode) {
        if root.childNode(withName: "htESMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindshieldStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESMGrass(on root: SCNNode) {
        if root.childNode(withName: "htESMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindshieldStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindshieldStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESMStone(on root: SCNNode) {
        if root.childNode(withName: "htESMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindshieldStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESMSoil(on root: SCNNode) {
        if root.childNode(withName: "htESMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWindshieldStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESMCloth(on root: SCNNode) {
        if root.childNode(withName: "htESMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWindshieldStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESMBase(on root: SCNNode) {
        if root.childNode(withName: "htESMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWindshieldStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESMShadow(on root: SCNNode) {
        if root.childNode(withName: "htESMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWindshieldStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindshieldStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
