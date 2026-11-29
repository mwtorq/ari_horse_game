import SceneKit
import UIKit

/// Soft HT SoftRollRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSMBlooms(on: root)
        addJSMStems(on: root)
        addJSMLeaves(on: root)
        addJSMBees(on: root)
        addJSMDew(on: root)
        addJSMGrass(on: root)
        addJSMButterfly(on: root)
        addJSMStone(on: root)
        addJSMSoil(on: root)
        addJSMCloth(on: root)
        addJSMBase(on: root)
        addJSMShadow(on: root)
        polishSoftRollRedBarnMossCrestMaterials(on: root)
    }

    private static func addJSMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSMStems(on root: SCNNode) {
        if root.childNode(withName: "htJSMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSMBees(on root: SCNNode) {
        if root.childNode(withName: "htJSMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSMDew(on root: SCNNode) {
        if root.childNode(withName: "htJSMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSMStone(on root: SCNNode) {
        if root.childNode(withName: "htJSMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSMBase(on root: SCNNode) {
        if root.childNode(withName: "htJSMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
