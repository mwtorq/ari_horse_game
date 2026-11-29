import SceneKit
import UIKit

/// Soft HT SoftMixingStickPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMixingStickPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPMBlooms(on: root)
        addEPMStems(on: root)
        addEPMLeaves(on: root)
        addEPMBees(on: root)
        addEPMDew(on: root)
        addEPMGrass(on: root)
        addEPMButterfly(on: root)
        addEPMStone(on: root)
        addEPMSoil(on: root)
        addEPMCloth(on: root)
        addEPMBase(on: root)
        addEPMShadow(on: root)
        polishSoftMixingStickPaintMossCrestMaterials(on: root)
    }

    private static func addEPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMixingStickPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPMStems(on root: SCNNode) {
        if root.childNode(withName: "htEPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMixingStickPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMixingStickPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPMBees(on root: SCNNode) {
        if root.childNode(withName: "htEPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMixingStickPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPMDew(on root: SCNNode) {
        if root.childNode(withName: "htEPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMixingStickPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMixingStickPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMixingStickPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPMStone(on root: SCNNode) {
        if root.childNode(withName: "htEPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMixingStickPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMixingStickPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMixingStickPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPMBase(on root: SCNNode) {
        if root.childNode(withName: "htEPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMixingStickPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMixingStickPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMixingStickPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
