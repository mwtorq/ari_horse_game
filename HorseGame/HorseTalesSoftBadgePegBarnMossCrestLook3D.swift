import SceneKit
import UIKit

/// Soft HT SoftBadgePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMUBlooms(on: root)
        addJMUStems(on: root)
        addJMULeaves(on: root)
        addJMUBees(on: root)
        addJMUDew(on: root)
        addJMUGrass(on: root)
        addJMUButterfly(on: root)
        addJMUStone(on: root)
        addJMUSoil(on: root)
        addJMUCloth(on: root)
        addJMUBase(on: root)
        addJMUShadow(on: root)
        polishSoftBadgePegBarnMossCrestMaterials(on: root)
    }

    private static func addJMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMUStems(on root: SCNNode) {
        if root.childNode(withName: "htJMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMUBees(on root: SCNNode) {
        if root.childNode(withName: "htJMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMUDew(on root: SCNNode) {
        if root.childNode(withName: "htJMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMUStone(on root: SCNNode) {
        if root.childNode(withName: "htJMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMUBase(on root: SCNNode) {
        if root.childNode(withName: "htJMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
