import SceneKit
import UIKit

/// Soft HT SoftMedalBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRCBlooms(on: root)
        addIRCStems(on: root)
        addIRCLeaves(on: root)
        addIRCBees(on: root)
        addIRCDew(on: root)
        addIRCGrass(on: root)
        addIRCButterfly(on: root)
        addIRCStone(on: root)
        addIRCSoil(on: root)
        addIRCCloth(on: root)
        addIRCBase(on: root)
        addIRCShadow(on: root)
        polishSoftMedalBoxBarnMossCrestMaterials(on: root)
    }

    private static func addIRCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRCStems(on root: SCNNode) {
        if root.childNode(withName: "htIRCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRCBees(on root: SCNNode) {
        if root.childNode(withName: "htIRCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRCDew(on root: SCNNode) {
        if root.childNode(withName: "htIRCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRCStone(on root: SCNNode) {
        if root.childNode(withName: "htIRCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRCBase(on root: SCNNode) {
        if root.childNode(withName: "htIRCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
