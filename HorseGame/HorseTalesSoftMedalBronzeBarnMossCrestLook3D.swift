import SceneKit
import UIKit

/// Soft HT SoftMedalBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQCBlooms(on: root)
        addIQCStems(on: root)
        addIQCLeaves(on: root)
        addIQCBees(on: root)
        addIQCDew(on: root)
        addIQCGrass(on: root)
        addIQCButterfly(on: root)
        addIQCStone(on: root)
        addIQCSoil(on: root)
        addIQCCloth(on: root)
        addIQCBase(on: root)
        addIQCShadow(on: root)
        polishSoftMedalBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addIQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQCStems(on root: SCNNode) {
        if root.childNode(withName: "htIQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQCBees(on root: SCNNode) {
        if root.childNode(withName: "htIQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQCDew(on root: SCNNode) {
        if root.childNode(withName: "htIQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQCStone(on root: SCNNode) {
        if root.childNode(withName: "htIQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQCBase(on root: SCNNode) {
        if root.childNode(withName: "htIQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
