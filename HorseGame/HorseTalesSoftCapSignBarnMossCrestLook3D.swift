import SceneKit
import UIKit

/// Soft HT SoftCapSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWRBlooms(on: root)
        addJWRStems(on: root)
        addJWRLeaves(on: root)
        addJWRBees(on: root)
        addJWRDew(on: root)
        addJWRGrass(on: root)
        addJWRButterfly(on: root)
        addJWRStone(on: root)
        addJWRSoil(on: root)
        addJWRCloth(on: root)
        addJWRBase(on: root)
        addJWRShadow(on: root)
        polishSoftCapSignBarnMossCrestMaterials(on: root)
    }

    private static func addJWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWRStems(on root: SCNNode) {
        if root.childNode(withName: "htJWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWRBees(on root: SCNNode) {
        if root.childNode(withName: "htJWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWRDew(on root: SCNNode) {
        if root.childNode(withName: "htJWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWRStone(on root: SCNNode) {
        if root.childNode(withName: "htJWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWRBase(on root: SCNNode) {
        if root.childNode(withName: "htJWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
