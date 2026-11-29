import SceneKit
import UIKit

/// Soft HT SoftBridleKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOEBlooms(on: root)
        addHOEStems(on: root)
        addHOELeaves(on: root)
        addHOEBees(on: root)
        addHOEDew(on: root)
        addHOEGrass(on: root)
        addHOEButterfly(on: root)
        addHOEStone(on: root)
        addHOESoil(on: root)
        addHOECloth(on: root)
        addHOEBase(on: root)
        addHOEShadow(on: root)
        polishSoftBridleKeeperMossCrestMaterials(on: root)
    }

    private static func addHOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOEStems(on root: SCNNode) {
        if root.childNode(withName: "htHOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOEBees(on root: SCNNode) {
        if root.childNode(withName: "htHOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOEDew(on root: SCNNode) {
        if root.childNode(withName: "htHOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOEStone(on root: SCNNode) {
        if root.childNode(withName: "htHOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOESoil(on root: SCNNode) {
        if root.childNode(withName: "htHOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOECloth(on root: SCNNode) {
        if root.childNode(withName: "htHOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOEBase(on root: SCNNode) {
        if root.childNode(withName: "htHOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBridleKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
