import SceneKit
import UIKit

/// Soft HT SoftAutomaticWatererMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutomaticWatererMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQCBlooms(on: root)
        addFQCStems(on: root)
        addFQCLeaves(on: root)
        addFQCBees(on: root)
        addFQCDew(on: root)
        addFQCGrass(on: root)
        addFQCButterfly(on: root)
        addFQCStone(on: root)
        addFQCSoil(on: root)
        addFQCCloth(on: root)
        addFQCBase(on: root)
        addFQCShadow(on: root)
        polishSoftAutomaticWatererMossCrestMaterials(on: root)
    }

    private static func addFQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutomaticWatererMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQCStems(on root: SCNNode) {
        if root.childNode(withName: "htFQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutomaticWatererMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutomaticWatererMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQCBees(on root: SCNNode) {
        if root.childNode(withName: "htFQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutomaticWatererMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQCDew(on root: SCNNode) {
        if root.childNode(withName: "htFQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutomaticWatererMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutomaticWatererMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutomaticWatererMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQCStone(on root: SCNNode) {
        if root.childNode(withName: "htFQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutomaticWatererMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomaticWatererMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomaticWatererMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQCBase(on root: SCNNode) {
        if root.childNode(withName: "htFQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomaticWatererMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomaticWatererMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutomaticWatererMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
