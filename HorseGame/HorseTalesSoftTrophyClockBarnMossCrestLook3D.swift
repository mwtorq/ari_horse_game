import SceneKit
import UIKit

/// Soft HT SoftTrophyClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPMBlooms(on: root)
        addIPMStems(on: root)
        addIPMLeaves(on: root)
        addIPMBees(on: root)
        addIPMDew(on: root)
        addIPMGrass(on: root)
        addIPMButterfly(on: root)
        addIPMStone(on: root)
        addIPMSoil(on: root)
        addIPMCloth(on: root)
        addIPMBase(on: root)
        addIPMShadow(on: root)
        polishSoftTrophyClockBarnMossCrestMaterials(on: root)
    }

    private static func addIPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPMStems(on root: SCNNode) {
        if root.childNode(withName: "htIPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPMBees(on root: SCNNode) {
        if root.childNode(withName: "htIPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPMDew(on root: SCNNode) {
        if root.childNode(withName: "htIPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPMStone(on root: SCNNode) {
        if root.childNode(withName: "htIPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPMBase(on root: SCNNode) {
        if root.childNode(withName: "htIPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
