import SceneKit
import UIKit

/// Soft HT SoftBandageBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandageBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATMBlooms(on: root)
        addATMStems(on: root)
        addATMLeaves(on: root)
        addATMBees(on: root)
        addATMDew(on: root)
        addATMGrass(on: root)
        addATMButterfly(on: root)
        addATMStone(on: root)
        addATMSoil(on: root)
        addATMCloth(on: root)
        addATMBase(on: root)
        addATMShadow(on: root)
        polishSoftBandageBinMossCrestMaterials(on: root)
    }

    private static func addATMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandageBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATMStems(on root: SCNNode) {
        if root.childNode(withName: "htATMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandageBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandageBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATMBees(on root: SCNNode) {
        if root.childNode(withName: "htATMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandageBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATMDew(on root: SCNNode) {
        if root.childNode(withName: "htATMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandageBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATMGrass(on root: SCNNode) {
        if root.childNode(withName: "htATMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandageBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandageBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATMStone(on root: SCNNode) {
        if root.childNode(withName: "htATMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandageBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATMSoil(on root: SCNNode) {
        if root.childNode(withName: "htATMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandageBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATMCloth(on root: SCNNode) {
        if root.childNode(withName: "htATMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandageBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATMBase(on root: SCNNode) {
        if root.childNode(withName: "htATMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandageBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATMShadow(on root: SCNNode) {
        if root.childNode(withName: "htATMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandageBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandageBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
