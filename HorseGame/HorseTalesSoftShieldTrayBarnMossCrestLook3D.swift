import SceneKit
import UIKit

/// Soft HT SoftShieldTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPUBlooms(on: root)
        addJPUStems(on: root)
        addJPULeaves(on: root)
        addJPUBees(on: root)
        addJPUDew(on: root)
        addJPUGrass(on: root)
        addJPUButterfly(on: root)
        addJPUStone(on: root)
        addJPUSoil(on: root)
        addJPUCloth(on: root)
        addJPUBase(on: root)
        addJPUShadow(on: root)
        polishSoftShieldTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPUStems(on root: SCNNode) {
        if root.childNode(withName: "htJPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPUBees(on root: SCNNode) {
        if root.childNode(withName: "htJPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPUDew(on root: SCNNode) {
        if root.childNode(withName: "htJPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPUStone(on root: SCNNode) {
        if root.childNode(withName: "htJPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPUBase(on root: SCNNode) {
        if root.childNode(withName: "htJPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
