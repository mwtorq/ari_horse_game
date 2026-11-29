import SceneKit
import UIKit

/// Soft HT SoftWagonJackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWagonJackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBEBlooms(on: root)
        addCBEStems(on: root)
        addCBELeaves(on: root)
        addCBEBees(on: root)
        addCBEDew(on: root)
        addCBEGrass(on: root)
        addCBEButterfly(on: root)
        addCBEStone(on: root)
        addCBESoil(on: root)
        addCBECloth(on: root)
        addCBEBase(on: root)
        addCBEShadow(on: root)
        polishSoftWagonJackMossCrestMaterials(on: root)
    }

    private static func addCBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWagonJackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBEStems(on root: SCNNode) {
        if root.childNode(withName: "htCBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWagonJackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWagonJackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBEBees(on root: SCNNode) {
        if root.childNode(withName: "htCBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWagonJackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBEDew(on root: SCNNode) {
        if root.childNode(withName: "htCBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWagonJackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWagonJackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWagonJackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBEStone(on root: SCNNode) {
        if root.childNode(withName: "htCBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWagonJackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBESoil(on root: SCNNode) {
        if root.childNode(withName: "htCBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWagonJackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBECloth(on root: SCNNode) {
        if root.childNode(withName: "htCBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWagonJackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBEBase(on root: SCNNode) {
        if root.childNode(withName: "htCBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWagonJackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWagonJackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWagonJackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
