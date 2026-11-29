import SceneKit
import UIKit

/// Soft HT SoftFlagFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWUBlooms(on: root)
        addIWUStems(on: root)
        addIWULeaves(on: root)
        addIWUBees(on: root)
        addIWUDew(on: root)
        addIWUGrass(on: root)
        addIWUButterfly(on: root)
        addIWUStone(on: root)
        addIWUSoil(on: root)
        addIWUCloth(on: root)
        addIWUBase(on: root)
        addIWUShadow(on: root)
        polishSoftFlagFitBarnMossCrestMaterials(on: root)
    }

    private static func addIWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWUStems(on root: SCNNode) {
        if root.childNode(withName: "htIWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWUBees(on root: SCNNode) {
        if root.childNode(withName: "htIWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWUDew(on root: SCNNode) {
        if root.childNode(withName: "htIWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWUStone(on root: SCNNode) {
        if root.childNode(withName: "htIWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWUBase(on root: SCNNode) {
        if root.childNode(withName: "htIWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
