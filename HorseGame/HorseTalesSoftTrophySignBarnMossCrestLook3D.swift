import SceneKit
import UIKit

/// Soft HT SoftTrophySignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophySignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPLBlooms(on: root)
        addIPLStems(on: root)
        addIPLLeaves(on: root)
        addIPLBees(on: root)
        addIPLDew(on: root)
        addIPLGrass(on: root)
        addIPLButterfly(on: root)
        addIPLStone(on: root)
        addIPLSoil(on: root)
        addIPLCloth(on: root)
        addIPLBase(on: root)
        addIPLShadow(on: root)
        polishSoftTrophySignBarnMossCrestMaterials(on: root)
    }

    private static func addIPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophySignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPLStems(on root: SCNNode) {
        if root.childNode(withName: "htIPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophySignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophySignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPLBees(on root: SCNNode) {
        if root.childNode(withName: "htIPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophySignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPLDew(on root: SCNNode) {
        if root.childNode(withName: "htIPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophySignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophySignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophySignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPLStone(on root: SCNNode) {
        if root.childNode(withName: "htIPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophySignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophySignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophySignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPLBase(on root: SCNNode) {
        if root.childNode(withName: "htIPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophySignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophySignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophySignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
