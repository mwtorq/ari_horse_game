import SceneKit
import UIKit

/// Soft HT SoftMedalCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQWBlooms(on: root)
        addIQWStems(on: root)
        addIQWLeaves(on: root)
        addIQWBees(on: root)
        addIQWDew(on: root)
        addIQWGrass(on: root)
        addIQWButterfly(on: root)
        addIQWStone(on: root)
        addIQWSoil(on: root)
        addIQWCloth(on: root)
        addIQWBase(on: root)
        addIQWShadow(on: root)
        polishSoftMedalCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQWStems(on root: SCNNode) {
        if root.childNode(withName: "htIQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQWBees(on root: SCNNode) {
        if root.childNode(withName: "htIQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQWDew(on root: SCNNode) {
        if root.childNode(withName: "htIQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQWStone(on root: SCNNode) {
        if root.childNode(withName: "htIQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQWBase(on root: SCNNode) {
        if root.childNode(withName: "htIQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMedalCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
