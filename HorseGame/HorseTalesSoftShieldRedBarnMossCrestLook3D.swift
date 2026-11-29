import SceneKit
import UIKit

/// Soft HT SoftShieldRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOUBlooms(on: root)
        addJOUStems(on: root)
        addJOULeaves(on: root)
        addJOUBees(on: root)
        addJOUDew(on: root)
        addJOUGrass(on: root)
        addJOUButterfly(on: root)
        addJOUStone(on: root)
        addJOUSoil(on: root)
        addJOUCloth(on: root)
        addJOUBase(on: root)
        addJOUShadow(on: root)
        polishSoftShieldRedBarnMossCrestMaterials(on: root)
    }

    private static func addJOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOUStems(on root: SCNNode) {
        if root.childNode(withName: "htJOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOUBees(on root: SCNNode) {
        if root.childNode(withName: "htJOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOUDew(on root: SCNNode) {
        if root.childNode(withName: "htJOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOUStone(on root: SCNNode) {
        if root.childNode(withName: "htJOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOUBase(on root: SCNNode) {
        if root.childNode(withName: "htJOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
