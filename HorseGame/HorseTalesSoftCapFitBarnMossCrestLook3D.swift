import SceneKit
import UIKit

/// Soft HT SoftCapFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWOBlooms(on: root)
        addJWOStems(on: root)
        addJWOLeaves(on: root)
        addJWOBees(on: root)
        addJWODew(on: root)
        addJWOGrass(on: root)
        addJWOButterfly(on: root)
        addJWOStone(on: root)
        addJWOSoil(on: root)
        addJWOCloth(on: root)
        addJWOBase(on: root)
        addJWOShadow(on: root)
        polishSoftCapFitBarnMossCrestMaterials(on: root)
    }

    private static func addJWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWOStems(on root: SCNNode) {
        if root.childNode(withName: "htJWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWOBees(on root: SCNNode) {
        if root.childNode(withName: "htJWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWODew(on root: SCNNode) {
        if root.childNode(withName: "htJWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWOStone(on root: SCNNode) {
        if root.childNode(withName: "htJWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWOBase(on root: SCNNode) {
        if root.childNode(withName: "htJWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
