import SceneKit
import UIKit

/// Soft HT SoftTieFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILRBlooms(on: root)
        addILRStems(on: root)
        addILRLeaves(on: root)
        addILRBees(on: root)
        addILRDew(on: root)
        addILRGrass(on: root)
        addILRButterfly(on: root)
        addILRStone(on: root)
        addILRSoil(on: root)
        addILRCloth(on: root)
        addILRBase(on: root)
        addILRShadow(on: root)
        polishSoftTieFitBarnMossCrestMaterials(on: root)
    }

    private static func addILRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILRStems(on root: SCNNode) {
        if root.childNode(withName: "htILRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILRBees(on root: SCNNode) {
        if root.childNode(withName: "htILRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILRDew(on root: SCNNode) {
        if root.childNode(withName: "htILRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILRGrass(on root: SCNNode) {
        if root.childNode(withName: "htILRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILRStone(on root: SCNNode) {
        if root.childNode(withName: "htILRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILRSoil(on root: SCNNode) {
        if root.childNode(withName: "htILRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILRCloth(on root: SCNNode) {
        if root.childNode(withName: "htILRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILRBase(on root: SCNNode) {
        if root.childNode(withName: "htILRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILRShadow(on root: SCNNode) {
        if root.childNode(withName: "htILRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
