import SceneKit
import UIKit

/// Soft HT SoftBarOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKCBlooms(on: root)
        addDKCStems(on: root)
        addDKCLeaves(on: root)
        addDKCBees(on: root)
        addDKCDew(on: root)
        addDKCGrass(on: root)
        addDKCButterfly(on: root)
        addDKCStone(on: root)
        addDKCSoil(on: root)
        addDKCCloth(on: root)
        addDKCBase(on: root)
        addDKCShadow(on: root)
        polishSoftBarOilMossCrestMaterials(on: root)
    }

    private static func addDKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKCStems(on root: SCNNode) {
        if root.childNode(withName: "htDKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKCBees(on root: SCNNode) {
        if root.childNode(withName: "htDKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKCDew(on root: SCNNode) {
        if root.childNode(withName: "htDKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKCStone(on root: SCNNode) {
        if root.childNode(withName: "htDKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKCBase(on root: SCNNode) {
        if root.childNode(withName: "htDKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
