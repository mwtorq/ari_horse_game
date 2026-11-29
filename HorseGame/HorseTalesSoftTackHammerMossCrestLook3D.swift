import SceneKit
import UIKit

/// Soft HT SoftTackHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAMBlooms(on: root)
        addDAMStems(on: root)
        addDAMLeaves(on: root)
        addDAMBees(on: root)
        addDAMDew(on: root)
        addDAMGrass(on: root)
        addDAMButterfly(on: root)
        addDAMStone(on: root)
        addDAMSoil(on: root)
        addDAMCloth(on: root)
        addDAMBase(on: root)
        addDAMShadow(on: root)
        polishSoftTackHammerMossCrestMaterials(on: root)
    }

    private static func addDAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAMStems(on root: SCNNode) {
        if root.childNode(withName: "htDAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAMBees(on root: SCNNode) {
        if root.childNode(withName: "htDAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAMDew(on root: SCNNode) {
        if root.childNode(withName: "htDAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAMStone(on root: SCNNode) {
        if root.childNode(withName: "htDAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAMBase(on root: SCNNode) {
        if root.childNode(withName: "htDAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
