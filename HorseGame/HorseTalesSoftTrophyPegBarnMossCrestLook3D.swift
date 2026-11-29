import SceneKit
import UIKit

/// Soft HT SoftTrophyPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPKBlooms(on: root)
        addIPKStems(on: root)
        addIPKLeaves(on: root)
        addIPKBees(on: root)
        addIPKDew(on: root)
        addIPKGrass(on: root)
        addIPKButterfly(on: root)
        addIPKStone(on: root)
        addIPKSoil(on: root)
        addIPKCloth(on: root)
        addIPKBase(on: root)
        addIPKShadow(on: root)
        polishSoftTrophyPegBarnMossCrestMaterials(on: root)
    }

    private static func addIPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPKStems(on root: SCNNode) {
        if root.childNode(withName: "htIPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPKBees(on root: SCNNode) {
        if root.childNode(withName: "htIPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPKDew(on root: SCNNode) {
        if root.childNode(withName: "htIPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPKStone(on root: SCNNode) {
        if root.childNode(withName: "htIPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPKBase(on root: SCNNode) {
        if root.childNode(withName: "htIPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
