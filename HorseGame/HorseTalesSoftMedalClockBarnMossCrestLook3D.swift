import SceneKit
import UIKit

/// Soft HT SoftMedalClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQSBlooms(on: root)
        addIQSStems(on: root)
        addIQSLeaves(on: root)
        addIQSBees(on: root)
        addIQSDew(on: root)
        addIQSGrass(on: root)
        addIQSButterfly(on: root)
        addIQSStone(on: root)
        addIQSSoil(on: root)
        addIQSCloth(on: root)
        addIQSBase(on: root)
        addIQSShadow(on: root)
        polishSoftMedalClockBarnMossCrestMaterials(on: root)
    }

    private static func addIQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQSStems(on root: SCNNode) {
        if root.childNode(withName: "htIQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQSBees(on root: SCNNode) {
        if root.childNode(withName: "htIQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQSDew(on root: SCNNode) {
        if root.childNode(withName: "htIQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQSStone(on root: SCNNode) {
        if root.childNode(withName: "htIQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQSBase(on root: SCNNode) {
        if root.childNode(withName: "htIQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
