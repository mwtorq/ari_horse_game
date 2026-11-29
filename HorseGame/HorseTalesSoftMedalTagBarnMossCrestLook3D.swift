import SceneKit
import UIKit

/// Soft HT SoftMedalTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQMBlooms(on: root)
        addIQMStems(on: root)
        addIQMLeaves(on: root)
        addIQMBees(on: root)
        addIQMDew(on: root)
        addIQMGrass(on: root)
        addIQMButterfly(on: root)
        addIQMStone(on: root)
        addIQMSoil(on: root)
        addIQMCloth(on: root)
        addIQMBase(on: root)
        addIQMShadow(on: root)
        polishSoftMedalTagBarnMossCrestMaterials(on: root)
    }

    private static func addIQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQMStems(on root: SCNNode) {
        if root.childNode(withName: "htIQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQMBees(on root: SCNNode) {
        if root.childNode(withName: "htIQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQMDew(on root: SCNNode) {
        if root.childNode(withName: "htIQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQMStone(on root: SCNNode) {
        if root.childNode(withName: "htIQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQMBase(on root: SCNNode) {
        if root.childNode(withName: "htIQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
