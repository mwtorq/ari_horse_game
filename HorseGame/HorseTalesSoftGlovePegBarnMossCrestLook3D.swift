import SceneKit
import UIKit

/// Soft HT SoftGlovePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlovePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEMBlooms(on: root)
        addIEMStems(on: root)
        addIEMLeaves(on: root)
        addIEMBees(on: root)
        addIEMDew(on: root)
        addIEMGrass(on: root)
        addIEMButterfly(on: root)
        addIEMStone(on: root)
        addIEMSoil(on: root)
        addIEMCloth(on: root)
        addIEMBase(on: root)
        addIEMShadow(on: root)
        polishSoftGlovePegBarnMossCrestMaterials(on: root)
    }

    private static func addIEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlovePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEMStems(on root: SCNNode) {
        if root.childNode(withName: "htIEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlovePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlovePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEMBees(on root: SCNNode) {
        if root.childNode(withName: "htIEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlovePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEMDew(on root: SCNNode) {
        if root.childNode(withName: "htIEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlovePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlovePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlovePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEMStone(on root: SCNNode) {
        if root.childNode(withName: "htIEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlovePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEMBase(on root: SCNNode) {
        if root.childNode(withName: "htIEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlovePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
