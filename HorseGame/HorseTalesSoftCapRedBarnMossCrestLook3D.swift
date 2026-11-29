import SceneKit
import UIKit

/// Soft HT SoftCapRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWEBlooms(on: root)
        addJWEStems(on: root)
        addJWELeaves(on: root)
        addJWEBees(on: root)
        addJWEDew(on: root)
        addJWEGrass(on: root)
        addJWEButterfly(on: root)
        addJWEStone(on: root)
        addJWESoil(on: root)
        addJWECloth(on: root)
        addJWEBase(on: root)
        addJWEShadow(on: root)
        polishSoftCapRedBarnMossCrestMaterials(on: root)
    }

    private static func addJWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWEStems(on root: SCNNode) {
        if root.childNode(withName: "htJWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWEBees(on root: SCNNode) {
        if root.childNode(withName: "htJWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWEDew(on root: SCNNode) {
        if root.childNode(withName: "htJWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWEStone(on root: SCNNode) {
        if root.childNode(withName: "htJWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWESoil(on root: SCNNode) {
        if root.childNode(withName: "htJWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWECloth(on root: SCNNode) {
        if root.childNode(withName: "htJWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWEBase(on root: SCNNode) {
        if root.childNode(withName: "htJWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
