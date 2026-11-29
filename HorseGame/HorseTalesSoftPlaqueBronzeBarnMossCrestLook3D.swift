import SceneKit
import UIKit

/// Soft HT SoftPlaqueBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXMBlooms(on: root)
        addIXMStems(on: root)
        addIXMLeaves(on: root)
        addIXMBees(on: root)
        addIXMDew(on: root)
        addIXMGrass(on: root)
        addIXMButterfly(on: root)
        addIXMStone(on: root)
        addIXMSoil(on: root)
        addIXMCloth(on: root)
        addIXMBase(on: root)
        addIXMShadow(on: root)
        polishSoftPlaqueBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addIXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXMStems(on root: SCNNode) {
        if root.childNode(withName: "htIXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXMBees(on root: SCNNode) {
        if root.childNode(withName: "htIXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXMDew(on root: SCNNode) {
        if root.childNode(withName: "htIXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXMStone(on root: SCNNode) {
        if root.childNode(withName: "htIXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXMBase(on root: SCNNode) {
        if root.childNode(withName: "htIXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
