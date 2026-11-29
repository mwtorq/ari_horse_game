import SceneKit
import UIKit

/// Soft HT SoftBannerYellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerYellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITUBlooms(on: root)
        addITUStems(on: root)
        addITULeaves(on: root)
        addITUBees(on: root)
        addITUDew(on: root)
        addITUGrass(on: root)
        addITUButterfly(on: root)
        addITUStone(on: root)
        addITUSoil(on: root)
        addITUCloth(on: root)
        addITUBase(on: root)
        addITUShadow(on: root)
        polishSoftBannerYellowMossCrestMaterials(on: root)
    }

    private static func addITUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerYellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITUStems(on root: SCNNode) {
        if root.childNode(withName: "htITUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerYellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITULeaves(on root: SCNNode) {
        if root.childNode(withName: "htITULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerYellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITUBees(on root: SCNNode) {
        if root.childNode(withName: "htITUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerYellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITUDew(on root: SCNNode) {
        if root.childNode(withName: "htITUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerYellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITUGrass(on root: SCNNode) {
        if root.childNode(withName: "htITUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerYellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerYellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITUStone(on root: SCNNode) {
        if root.childNode(withName: "htITUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerYellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITUSoil(on root: SCNNode) {
        if root.childNode(withName: "htITUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerYellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITUCloth(on root: SCNNode) {
        if root.childNode(withName: "htITUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerYellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITUBase(on root: SCNNode) {
        if root.childNode(withName: "htITUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerYellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITUShadow(on root: SCNNode) {
        if root.childNode(withName: "htITUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBannerYellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerYellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
