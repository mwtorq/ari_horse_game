import SceneKit
import UIKit

/// Soft HT SoftPatternedGroundMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPatternedGroundMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBamBlooms(on: root)
        addBamStems(on: root)
        addBamLeaves(on: root)
        addBamBees(on: root)
        addBamDew(on: root)
        addBamGrass(on: root)
        addBamButterfly(on: root)
        addBamStone(on: root)
        addBamSoil(on: root)
        addBamCloth(on: root)
        addBamBase(on: root)
        addBamShadow(on: root)
        polishSoftPatternedGroundMossCrestMaterials(on: root)
    }

    private static func addBamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPatternedGroundMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBamStems(on root: SCNNode) {
        if root.childNode(withName: "htBamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPatternedGroundMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPatternedGroundMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBamBees(on root: SCNNode) {
        if root.childNode(withName: "htBamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPatternedGroundMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBamDew(on root: SCNNode) {
        if root.childNode(withName: "htBamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPatternedGroundMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBamGrass(on root: SCNNode) {
        if root.childNode(withName: "htBamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPatternedGroundMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPatternedGroundMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBamStone(on root: SCNNode) {
        if root.childNode(withName: "htBamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPatternedGroundMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBamSoil(on root: SCNNode) {
        if root.childNode(withName: "htBamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPatternedGroundMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBamCloth(on root: SCNNode) {
        if root.childNode(withName: "htBamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPatternedGroundMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBamBase(on root: SCNNode) {
        if root.childNode(withName: "htBamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPatternedGroundMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBamShadow(on root: SCNNode) {
        if root.childNode(withName: "htBamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBamShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPatternedGroundMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPatternedGroundMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
