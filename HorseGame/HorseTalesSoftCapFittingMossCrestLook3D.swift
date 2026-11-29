import SceneKit
import UIKit

/// Soft HT SoftCapFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSOBlooms(on: root)
        addCSOStems(on: root)
        addCSOLeaves(on: root)
        addCSOBees(on: root)
        addCSODew(on: root)
        addCSOGrass(on: root)
        addCSOButterfly(on: root)
        addCSOStone(on: root)
        addCSOSoil(on: root)
        addCSOCloth(on: root)
        addCSOBase(on: root)
        addCSOShadow(on: root)
        polishSoftCapFittingMossCrestMaterials(on: root)
    }

    private static func addCSOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSOStems(on root: SCNNode) {
        if root.childNode(withName: "htCSOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSOBees(on root: SCNNode) {
        if root.childNode(withName: "htCSOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSODew(on root: SCNNode) {
        if root.childNode(withName: "htCSODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSOStone(on root: SCNNode) {
        if root.childNode(withName: "htCSOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSOBase(on root: SCNNode) {
        if root.childNode(withName: "htCSOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
